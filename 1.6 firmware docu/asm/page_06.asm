; TI-86, ROM prototype 1.6 avec chargeur flash : page 06 (fichier 18000 a 1BFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 06h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L06_4000:      ; installe le contexte 06:405Fh : réglage des axes (AXES) ; vient de 00:3F74, 06:425C
  4000  215f40         LD HL,405F            
  4003  cdd907         CALL 07D9             
  4006  fdcb1a56       BIT 2,(IY+26)         
  400A  280c           JR Z,4018             
  400C  211243         LD HL,4312            
  400F  3e00           LD A,00               
  4011  32bad2         LD (D2BA),A           
  4014  3e4c           LD A,4C               
  4016  181c           JR 4034               

L06_4018:      ; vient de 06:400A
  4018  fdcb1a46       BIT 0,(IY+26)         
  401C  280c           JR Z,402A             
  401E  211f43         LD HL,431F            
  4021  3e01           LD A,01               
  4023  32bad2         LD (D2BA),A           
  4026  3e83           LD A,83               
  4028  180a           JR 4034               

L06_402A:      ; vient de 06:401C
  402A  212c43         LD HL,432C            
  402D  3e02           LD A,02               
  402F  32bad2         LD (D2BA),A           
  4032  3e83           LD A,83               
L06_4034:      ; vient de 06:4016, 06:4028
  4034  f5             PUSH AF               
  4035  c5             PUSH BC               
  4036  e7             RST 20                
  4037  cd2611         CALL 1126             ; _MOV10B
  403A  2189c0         LD HL,C089            ; adresse de _OP1
  403D  c1             POP BC                
  403E  cd0c4b         CALL 4B0C             
  4041  cdf03b         CALL 3BF0             
  4044  f1             POP AF                
  4045  cd7a3c         CALL 3C7A             
  4048  dd210102       LD IX,0201            
  404C  dd2269d0       LD (D069),IX          
  4050  cd803c         CALL 3C80             
  4053  cd6c42         CALL 426C             
L06_4056:      ; vient de 06:423D
  4056  cdca4b         CALL 4BCA             
  4059  cdf340         CALL 40F3             
  405C  c3b74b         JP 4BB7               

; descripteur de contexte : 6 routines puis 1 octet
  405F  dw 4225h        ; L06_4225
  4061  dw 2DC2h        ; L00_2DC2
  4063  dw 7B7Eh        ; L06_7B7E
  4065  dw 2D0Eh        ; L00_2D0E
  4067  dw 2D14h        ; L00_2D14
  4069  dw 40F2h        ; L06_40F2
  406B  db 0Ah

  406C  db 78h,00h,79h,00h

  4070  db "fldRes",0

  4077  db "dTime",0

  407D  db "l@n@n@p@l@n@w@p@}@"

  408F  db 81h,40h,85h,40h,02h,02h,04h

L06_4096:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:421E, 06:427D
  4096  d5             PUSH DE               
  4097  e5             PUSH HL               
  4098  3abad2         LD A,(D2BA)           
  409B  5f             LD E,A                
  409C  1600           LD D,00               
  409E  219340         LD HL,4093            
  40A1  19             ADD HL,DE             
  40A2  7e             LD A,(HL)             
  40A3  e1             POP HL                
  40A4  d1             POP DE                
  40A5  c9             RET                   

L06_40A6:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4208, 06:7B84
  40A6  cd5e4f         CALL 4F5E             
  40A9  cdaa16         CALL 16AA             
  40AC  cd9841         CALL 4198             
  40AF  e5             PUSH HL               
  40B0  cdc542         CALL 42C5             
  40B3  fe02           CP 02                 
  40B5  201b           JR NZ,40D2            
  40B7  cd522e         CALL 2E52             
  40BA  e1             POP HL                
  40BB  cdf942         CALL 42F9             
  40BE  fe00           CP 00                 
  40C0  2805           JR Z,40C7             
  40C2  cd2a32         CALL 322A             
  40C5  1828           JR 40EF               

L06_40C7:      ; vient de 06:40C0
  40C7  eb             EX DE,HL              
  40C8  2189c0         LD HL,C089            ; adresse de _OP1
  40CB  010a00         LD BC,000A            
  40CE  edb0           LDIR                  
  40D0  181d           JR 40EF               

L06_40D2:      ; vient de 06:40B5
  40D2  e1             POP HL                
  40D3  7e             LD A,(HL)             
  40D4  f5             PUSH AF               
  40D5  e5             PUSH HL               
  40D6  af             XOR A                 
  40D7  cddc31         CALL 31DC             
  40DA  e1             POP HL                
  40DB  f1             POP AF                
  40DC  4f             LD C,A                
  40DD  7e             LD A,(HL)             
  40DE  47             LD B,A                
  40DF  cdc542         CALL 42C5             
  40E2  fe01           CP 01                 
  40E4  2009           JR NZ,40EF            
  40E6  78             LD A,B                
  40E7  cded42         CALL 42ED             
  40EA  3003           JR NC,40EF            
  40EC  c3a40e         JP 0EA4               

L06_40EF:      ; vient de 06:40C5, 06:40D0, 06:40E4, 06:40EA
  40EF  cd8d4f         CALL 4F8D             
L06_40F2:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh)
  40F2  c9             RET                   

L06_40F3:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4059, 06:4202
  40F3  cd9841         CALL 4198             
  40F6  e5             PUSH HL               
  40F7  cdc542         CALL 42C5             
  40FA  fe02           CP 02                 
  40FC  2019           JR NZ,4117            
  40FE  e1             POP HL                
  40FF  cdf942         CALL 42F9             
  4102  fe00           CP 00                 
  4104  2805           JR Z,410B             
  4106  cd2c39         CALL 392C             
  4109  1808           JR 4113               

L06_410B:      ; vient de 06:4104
  410B  1189c0         LD DE,C089            ; adresse de _OP1
  410E  010a00         LD BC,000A            
  4111  edb0           LDIR                  
L06_4113:      ; vient de 06:4109
  4113  cd202d         CALL 2D20             
  4116  c9             RET                   

L06_4117:      ; vient de 06:40FC
  4117  e1             POP HL                
  4118  7e             LD A,(HL)             
  4119  cd5641         CALL 4156             
  411C  cdbc30         CALL 30BC             
  411F  fdcb0cc6       SET 0,(IY+12)         ; curflags
  4123  3a5cd0         LD A,(D05C)           
  4126  2a5dd0         LD HL,(D05D)          
  4129  327ec3         LD (C37E),A           
  412C  227fc3         LD (C37F),HL          
  412F  3aefc3         LD A,(C3EF)           
  4132  32f0c3         LD (C3F0),A           
  4135  2189c0         LD HL,C089            ; adresse de _OP1
L06_4138:      ; vient de 06:4142
  4138  7e             LD A,(HL)             
  4139  b7             OR A                  
  413A  2808           JR Z,4144             
  413C  cd262d         CALL 2D26             
  413F  3803           JR C,4144             
  4141  23             INC HL                
  4142  18f4           JR 4138               

L06_4144:      ; vient de 06:413A, 06:413F
  4144  fdcb0c86       RES 0,(IY+12)         ; curflags
  4148  d8             RET C                 
  4149  3a7ec3         LD A,(C37E)           
  414C  2a7fc3         LD HL,(C37F)          
L06_414F:      ; range A et HL, trois octets, en D05Ch ; 6 références
  414F  325cd0         LD (D05C),A           
  4152  225dd0         LD (D05D),HL          
  4155  c9             RET                   

L06_4156:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4119
  4156  1189c0         LD DE,C089            ; adresse de _OP1
  4159  fe2a           CP 2A                 
  415B  d2050f         JP NC,0F05            
  415E  fe00           CP 00                 
  4160  2004           JR NZ,4166            
  4162  3e74           LD A,74               
  4164  182a           JR 4190               

L06_4166:      ; vient de 06:4160
  4166  fe10           CP 10                 
  4168  da050f         JP C,0F05             
  416B  2004           JR NZ,4171            
  416D  3e51           LD A,51               
  416F  181f           JR 4190               

L06_4171:      ; vient de 06:416B
  4171  3e51           LD A,51               
  4173  cd9441         CALL 4194             
  4176  fe1a           CP 1A                 
  4178  3814           JR C,418E             
  417A  fe20           CP 20                 
  417C  da050f         JP C,0F05             
  417F  2004           JR NZ,4185            
  4181  3e27           LD A,27               
  4183  180b           JR 4190               

L06_4185:      ; vient de 06:417F
  4185  3e27           LD A,27               
  4187  cd9441         CALL 4194             
  418A  c610           ADD A,10              
  418C  1802           JR 4190               

L06_418E:      ; vient de 06:4178
  418E  c620           ADD A,20              
L06_4190:      ; vient de 06:4164, 06:416F, 06:4183, 06:418C
  4190  cd9441         CALL 4194             
  4193  97             SUB A                 
L06_4194:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4173, 06:4187, 06:4190
  4194  12             LD (DE),A             
  4195  13             INC DE                
  4196  7e             LD A,(HL)             
  4197  c9             RET                   

L06_4198:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:40AC, 06:40F3
  4198  3abad2         LD A,(D2BA)           
  419B  fe00           CP 00                 
  419D  2014           JR NZ,41B3            
  419F  21edc7         LD HL,C7ED            
  41A2  3a0fc0         LD A,(C00F)           ; _curRow
  41A5  fe03           CP 03                 
  41A7  d2050f         JP NC,0F05            
  41AA  fe01           CP 01                 
  41AC  da050f         JP C,0F05             
  41AF  c8             RET Z                 
  41B0  23             INC HL                
  41B1  1840           JR 41F3               

L06_41B3:      ; vient de 06:419D
  41B3  fe01           CP 01                 
  41B5  2016           JR NZ,41CD            
  41B7  21efc7         LD HL,C7EF            
  41BA  3a0fc0         LD A,(C00F)           ; _curRow
  41BD  fe03           CP 03                 
  41BF  d2050f         JP NC,0F05            
  41C2  fe01           CP 01                 
  41C4  da050f         JP C,0F05             
  41C7  c8             RET Z                 
  41C8  21fcc7         LD HL,C7FC            
  41CB  1826           JR 41F3               

L06_41CD:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:41B5
  41CD  3a0fc0         LD A,(C00F)           ; _curRow
  41D0  fe01           CP 01                 
  41D2  2005           JR NZ,41D9            
  41D4  21f0c7         LD HL,C7F0            
  41D7  181a           JR 41F3               

L06_41D9:      ; vient de 06:41D2
  41D9  fe02           CP 02                 
  41DB  2005           JR NZ,41E2            
  41DD  21f1c7         LD HL,C7F1            
  41E0  1811           JR 41F3               

L06_41E2:      ; vient de 06:41DB
  41E2  fe03           CP 03                 
  41E4  2005           JR NZ,41EB            
  41E6  21f2c7         LD HL,C7F2            
  41E9  1808           JR 41F3               

L06_41EB:      ; vient de 06:41E4
  41EB  fe04           CP 04                 
  41ED  c2050f         JP NZ,0F05            
  41F0  21fcc7         LD HL,C7FC            
L06_41F3:      ; vient de 06:41B1, 06:41CB, 06:41D7, 06:41E0, 06:41E9
  41F3  c9             RET                   

L06_41F4:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:420B, 06:4276
  41F4  cd2c2d         CALL 2D2C             
  41F7  219fc0         LD HL,C09F            ; adresse de _OP3
  41FA  3e00           LD A,00               
  41FC  cd4f41         CALL 414F             
  41FF  cd322d         CALL 2D32             
  4202  cdf340         CALL 40F3             
  4205  c37076         JP 7670               

L06_4208:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4231, 06:4248
  4208  cda640         CALL 40A6             
  420B  cdf441         CALL 41F4             
  420E  3a69d0         LD A,(D069)           
  4211  216ad0         LD HL,D06A            
  4214  be             CP (HL)               
  4215  3803           JR C,421A             
  4217  326ad0         LD (D06A),A           
L06_421A:      ; vient de 06:4215
  421A  3a69d0         LD A,(D069)           
  421D  5f             LD E,A                
  421E  cd9640         CALL 4096             
  4221  57             LD D,A                
  4222  7b             LD A,E                
  4223  ba             CP D                  
  4224  c9             RET                   

L06_4225:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh)
  4225  fe06           CP 06                 
  4227  2804           JR Z,422D             
  4229  fe04           CP 04                 
  422B  2013           JR NZ,4240            
L06_422D:      ; vient de 06:4227
  422D  cd6e30         CALL 306E             
  4230  c8             RET Z                 
  4231  cd0842         CALL 4208             
  4234  3007           JR NC,423D            
  4236  3c             INC A                 
L06_4237:      ; vient de 06:4250
  4237  3269d0         LD (D069),A           
  423A  320fc0         LD (C00F),A           ; _curRow
L06_423D:      ; vient de 06:4234, 06:424D
  423D  c35640         JP 4056               

L06_4240:      ; vient de 06:422B
  4240  fe03           CP 03                 
  4242  200e           JR NZ,4252            
  4244  cd6e30         CALL 306E             
  4247  c8             RET Z                 
  4248  cd0842         CALL 4208             
  424B  fe01           CP 01                 
  424D  28ee           JR Z,423D             
  424F  3d             DEC A                 
  4250  18e5           JR 4237               

L06_4252:      ; vient de 06:4242
  4252  fec1           CP C1                 
  4254  2009           JR NZ,425F            
  4256  cd7e7b         CALL 7B7E             
  4259  cdee3d         CALL 3DEE             ; _clrScrn
  425C  c30040         JP 4000               

L06_425F:      ; vient de 06:4254
  425F  fe16           CP 16                 
  4261  c8             RET Z                 
  4262  fdcb10a6       RES 4,(IY+16)         
  4266  c3674c         JP 4C67               

L06_4269:      ; vient de 06:4287
  4269  320fc0         LD (C00F),A           ; _curRow
L06_426C:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4053
  426C  cd9042         CALL 4290             
  426F  3a6ad0         LD A,(D06A)           
  4272  fe00           CP 00                 
  4274  2803           JR Z,4279             
  4276  cdf441         CALL 41F4             
L06_4279:      ; vient de 06:4274
  4279  3a0fc0         LD A,(C00F)           ; _curRow
  427C  5f             LD E,A                
  427D  cd9640         CALL 4096             
  4280  bb             CP E                  
  4281  3806           JR C,4289             
  4283  2804           JR Z,4289             
  4285  7b             LD A,E                
  4286  3c             INC A                 
  4287  18e0           JR 4269               

L06_4289:      ; vient de 06:4281, 06:4283
  4289  3a69d0         LD A,(D069)           
  428C  320fc0         LD (C00F),A           ; _curRow
  428F  c9             RET                   

L06_4290:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:426C
  4290  3abad2         LD A,(D2BA)           
  4293  5f             LD E,A                
  4294  cb23           SLA E                 
  4296  1600           LD D,00               
  4298  218d40         LD HL,408D            
  429B  19             ADD HL,DE             
  429C  cd3300         CALL 0033             
  429F  3e01           LD A,01               
  42A1  3210c0         LD (C010),A           ; _curCol
  42A4  3a0fc0         LD A,(C00F)           ; _curRow
  42A7  d601           SUB 01                
  42A9  07             RLCA                  
  42AA  5f             LD E,A                
  42AB  1600           LD D,00               
  42AD  19             ADD HL,DE             
  42AE  cd3300         CALL 0033             
  42B1  cdba42         CALL 42BA             
  42B4  3e3d           LD A,3D               
  42B6  cdb63f         CALL 3FB6             ; _putc
  42B9  c9             RET                   

L06_42BA:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:42B1, 06:42C2
  42BA  7e             LD A,(HL)             
  42BB  b7             OR A                  
  42BC  2806           JR Z,42C4             
  42BE  cdb63f         CALL 3FB6             ; _putc
  42C1  23             INC HL                
  42C2  18f6           JR 42BA               

L06_42C4:      ; vient de 06:42BC
  42C4  c9             RET                   

L06_42C5:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:40B0, 06:40DF, 06:40F7
  42C5  3abad2         LD A,(D2BA)           
  42C8  fe00           CP 00                 
  42CA  2004           JR NZ,42D0            
  42CC  3e00           LD A,00               
  42CE  181c           JR 42EC               

L06_42D0:      ; vient de 06:42CA
  42D0  fe01           CP 01                 
  42D2  200b           JR NZ,42DF            
  42D4  3a0fc0         LD A,(C00F)           ; _curRow
  42D7  fe01           CP 01                 
  42D9  200f           JR NZ,42EA            
  42DB  3e01           LD A,01               
  42DD  180d           JR 42EC               

L06_42DF:      ; vient de 06:42D2
  42DF  3a0fc0         LD A,(C00F)           ; _curRow
  42E2  fe03           CP 03                 
  42E4  3004           JR NC,42EA            
  42E6  3e01           LD A,01               
  42E8  1802           JR 42EC               

L06_42EA:      ; vient de 06:42D9, 06:42E4
  42EA  3e02           LD A,02               
L06_42EC:      ; vient de 06:42CE, 06:42DD, 06:42E8
  42EC  c9             RET                   

L06_42ED:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:40E7
  42ED  b7             OR A                  
  42EE  fe00           CP 00                 
  42F0  2002           JR NZ,42F4            
  42F2  37             SCF                   
  42F3  c9             RET                   

L06_42F4:      ; vient de 06:42F0
  42F4  cb6f           BIT 5,A               
  42F6  c8             RET Z                 
  42F7  37             SCF                   
  42F8  c9             RET                   

L06_42F9:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:40BB, 06:40FF
  42F9  af             XOR A                 
  42FA  3ef2           LD A,F2               
  42FC  bd             CP L                  
  42FD  2008           JR NZ,4307            
  42FF  3ec7           LD A,C7               
  4301  bc             CP H                  
  4302  2003           JR NZ,4307            
  4304  3e3a           LD A,3A               
  4306  c9             RET                   

L06_4307:      ; vient de 06:42FD, 06:4302
  4307  3efc           LD A,FC               
  4309  bd             CP L                  
  430A  c0             RET NZ                
  430B  3ec7           LD A,C7               
  430D  bc             CP H                  
  430E  c0             RET NZ                
  430F  3e38           LD A,38               
  4311  c9             RET                   

  4312  db "AXES: FldOff",0

  431F  db "AXES: SlpFld",0

  432C  db "AXES: DirFld",0

L06_4339:      ; installe le contexte 06:4363h : éditeur des constantes ; vient de 00:3EE4, 06:437F, 06:43F0, 06:4409
  4339  216343         LD HL,4363            
  433C  cdd107         CALL 07D1             
  433F  cd963e         CALL 3E96             
  4342  3e1a           LD A,1A               
  4344  cd7a3c         CALL 3C7A             
  4347  215425         LD HL,2554            
  434A  cd0c4b         CALL 4B0C             
  434D  cd803c         CALL 3C80             
  4350  3e02           LD A,02               
  4352  320fc0         LD (C00F),A           ; _curRow
  4355  97             SUB A                 
  4356  3210c0         LD (C010),A           ; _curCol
  4359  219527         LD HL,2795            
  435C  cdd03d         CALL 3DD0             ; _puts
  435F  cdd25d         CALL 5DD2             
  4362  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  4363  dw 4371h        ; L06_4371
  4365  dw 2DC2h        ; L00_2DC2
  4367  dw 7B6Dh        ; L06_7B6D
  4369  dw 2D0Eh        ; L00_2D0E
  436B  dw 2CD8h        ; L00_2CD8
  436D  dw 4370h        ; L06_4370
  436F  db 0Ah

L06_4370:      ; partie de l'écran éditeur des constantes (contexte 06:4363h)
  4370  c9             RET                   

L06_4371:      ; partie de l'écran éditeur des constantes (contexte 06:4363h)
  4371  fdcb1e46       BIT 0,(IY+30)         
  4375  ca7a53         JP Z,537A             
  4378  fec1           CP C1                 
  437A  2006           JR NZ,4382            
  437C  cd6d7b         CALL 7B6D             
  437F  c33943         JP 4339               

L06_4382:      ; vient de 06:437A
  4382  fe04           CP 04                 
  4384  2005           JR NZ,438B            
  4386  3e06           LD A,06               
  4388  3205c0         LD (C005),A           
L06_438B:      ; vient de 06:4384
  438B  cdea5d         CALL 5DEA             
  438E  d0             RET NC                
  438F  3e08           LD A,08               
  4391  cd057c         CALL 7C05             
  4394  380c           JR C,43A2             
  4396  cd6632         CALL 3266             
  4399  e61e           AND 1E                
  439B  fe08           CP 08                 
  439D  280c           JR Z,43AB             
  439F  cd0520         CALL 2005             ; _delvar
L06_43A2:      ; vient de 06:4394
  43A2  cdc61e         CALL 1EC6             ; _CREATERCONST
  43A5  cd5d44         CALL 445D             
  43A8  cddf10         CALL 10DF             ; _OP4TOOP1
L06_43AB:      ; vient de 06:439D
  43AB  cd3168         CALL 6831             
  43AE  21142d         LD HL,2D14            
  43B1  22afc1         LD (C1AF),HL          
  43B4  3e5b           LD A,5B               
  43B6  cd7a3c         CALL 3C7A             
L06_43B9:      ; vient de 06:445A
  43B9  3e02           LD A,02               
  43BB  320fc0         LD (C00F),A           ; _curRow
  43BE  97             SUB A                 
  43BF  3210c0         LD (C010),A           ; _curCol
  43C2  cbe7           SET 4,A               
  43C4  32b0d1         LD (D1B0),A           
  43C7  cd6d44         CALL 446D             
  43CA  21d943         LD HL,43D9            
  43CD  22a7c1         LD (C1A7),HL          
L06_43D0:      ; vient de 06:43E4
  43D0  cdca4b         CALL 4BCA             
  43D3  cd8944         CALL 4489             
  43D6  c3b74b         JP 4BB7               

L06_43D9:      ; routine de contexte, rangée comme première routine en 06:43CA
  43D9  fe06           CP 06                 
  43DB  2804           JR Z,43E1             
  43DD  fe04           CP 04                 
  43DF  2005           JR NZ,43E6            
L06_43E1:      ; vient de 06:43DB
  43E1  cd9344         CALL 4493             
  43E4  18ea           JR 43D0               

L06_43E6:      ; vient de 06:43DF
  43E6  fe03           CP 03                 
  43E8  2009           JR NZ,43F3            
  43EA  cd9344         CALL 4493             
L06_43ED:      ; vient de 06:4440
  43ED  cdb621         CALL 21B6             
  43F0  c33943         JP 4339               

L06_43F3:      ; vient de 06:43E8
  43F3  fea9           CP A9                 
  43F5  282d           JR Z,4424             
  43F7  fea5           CP A5                 
  43F9  2838           JR Z,4433             
  43FB  fe95           CP 95                 
  43FD  2813           JR Z,4412             
  43FF  fec1           CP C1                 
  4401  2009           JR NZ,440C            
  4403  cd6d7b         CALL 7B6D             
  4406  cdee3d         CALL 3DEE             ; _clrScrn
  4409  c33943         JP 4339               

L06_440C:      ; vient de 06:4401
  440C  fe16           CP 16                 
  440E  c2674c         JP NZ,4C67            
  4411  c9             RET                   

L06_4412:      ; vient de 06:43FD
  4412  cd402e         CALL 2E40             
  4415  cd5423         CALL 2354             
  4418  d7             RST 10                
  4419  da3644         JP C,4436             
  441C  cd6632         CALL 3266             
  441F  cd0520         CALL 2005             ; _delvar
  4422  1812           JR 4436               

L06_4424:      ; vient de 06:43F5
  4424  cd9344         CALL 4493             
  4427  cd5423         CALL 2354             
  442A  f601           OR 01                 
  442C  3e00           LD A,00               
  442E  cdf02c         CALL 2CF0             
  4431  180d           JR 4440               

L06_4433:      ; vient de 06:43F9
  4433  cd9344         CALL 4493             
L06_4436:      ; vient de 06:4419, 06:4422
  4436  cd5423         CALL 2354             
  4439  f601           OR 01                 
  443B  3e00           LD A,00               
  443D  cdc63b         CALL 3BC6             
L06_4440:      ; vient de 06:4431
  4440  38ab           JR C,43ED             
  4442  cdde21         CALL 21DE             
  4445  cde910         CALL 10E9             ; _OP3TOOP1
  4448  cd4f22         CALL 224F             
  444B  3e01           LD A,01               
  444D  320fc0         LD (C00F),A           ; _curRow
  4450  97             SUB A                 
  4451  3210c0         LD (C010),A           ; _curCol
  4454  cd824e         CALL 4E82             
  4457  cdc875         CALL 75C8             
  445A  c3b943         JP 43B9               

L06_445D:      ; vient de 00:31B8, 06:43A5
  445D  eb             EX DE,HL              
  445E  78             LD A,B                
  445F  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  4462  af             XOR A                 
  4463  219d0f         LD HL,0F9D            
  4466  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  4469  cd0e36         CALL 360E             ; _ABS_MOV10B
  446C  c9             RET                   

L06_446D:      ; affiche « Value= » ; vient de 06:43C7
  446D  3e02           LD A,02               
  446F  320fc0         LD (C00F),A           ; _curRow
  4472  97             SUB A                 
  4473  3210c0         LD (C010),A           ; _curCol
  4476  219527         LD HL,2795            
  4479  cdd03d         CALL 3DD0             ; _puts
L06_447C:      ; vient de 06:44A7
  447C  cd824e         CALL 4E82             
  447F  cd8176         CALL 7681             
  4482  cd8944         CALL 4489             
  4485  cd7076         CALL 7670             
  4488  c9             RET                   

L06_4489:      ; partie de l'écran éditeur des constantes (contexte 06:4363h) ; vient de 06:43D3, 06:4482
  4489  cd5423         CALL 2354             
  448C  cd2639         CALL 3926             
  448F  cd202d         CALL 2D20             
  4492  c9             RET                   

L06_4493:      ; vient de 06:43E1, 06:43EA, 06:4424, 06:4433
  4493  cd6e30         CALL 306E             
  4496  2003           JR NZ,449B            
  4498  33             INC SP                
  4499  33             INC SP                
  449A  c9             RET                   

L06_449B:      ; vient de 06:4496
  449B  21b405         LD HL,05B4            
  449E  cd410f         CALL 0F41             
  44A1  cda944         CALL 44A9             
  44A4  cd670f         CALL 0F67             
  44A7  18d3           JR 447C               

L06_44A9:      ; vient de 06:44A1, 06:7B79
  44A9  cd522e         CALL 2E52             
  44AC  cd4a23         CALL 234A             
  44AF  fdcb056e       BIT 5,(IY+5)          ; textflags
  44B3  2807           JR Z,44BC             
  44B5  df             RST 18                
  44B6  cde910         CALL 10E9             ; _OP3TOOP1
  44B9  cd3032         CALL 3230             
L06_44BC:      ; vient de 06:44B3
  44BC  cd8a4f         CALL 4F8A             
  44BF  c9             RET                   

  44C0  db "INITIAL CONDITIONS",0

L06_44D3:      ; vient de 06:46EB
  44D3  cddf7b         CALL 7BDF             
  44D6  cdee3d         CALL 3DEE             ; _clrScrn
L06_44D9:      ; installe le contexte 06:4529h : conditions initiales des équations différentielles ; vient de 00:3F6E
  44D9  212945         LD HL,4529            
  44DC  cdd907         CALL 07D9             
  44DF  21c044         LD HL,44C0            
  44E2  e7             RST 20                
  44E3  cd2611         CALL 1126             ; _MOV10B
  44E6  2189c0         LD HL,C089            ; adresse de _OP1
  44E9  cd0c4b         CALL 4B0C             
  44EC  cdf03b         CALL 3BF0             
  44EF  cd1c46         CALL 461C             
  44F2  cd803c         CALL 3C80             
  44F5  cd1f45         CALL 451F             
  44F8  cdf446         CALL 46F4             
  44FB  214f46         LD HL,464F            
  44FE  22a7c1         LD (C1A7),HL          
L06_4501:      ; vient de 06:46A4
  4501  cdca4b         CALL 4BCA             
  4504  cdf054         CALL 54F0             
L06_4507:      ; vient de 06:450D
  4507  dabf4b         JP C,4BBF             
  450A  cda545         CALL 45A5             
  450D  38f8           JR C,4507             
  450F  fe04           CP 04                 
  4511  2004           JR NZ,4517            
  4513  cda22c         CALL 2CA2             
  4516  c9             RET                   

L06_4517:      ; vient de 06:4511
  4517  eb             EX DE,HL              
  4518  78             LD A,B                
  4519  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  451C  c3b44b         JP 4BB4               

L06_451F:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:44F5, 06:67ED
  451F  cd3e46         CALL 463E             
  4522  216cd0         LD HL,D06C            
  4525  be             CP (HL)               
  4526  d8             RET C                 
  4527  77             LD (HL),A             
  4528  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  4529  dw 464Fh        ; L06_464F
  452B  dw 2DC2h        ; L00_2DC2
  452D  dw 7BDFh        ; L06_7BDF
  452F  dw 2D0Eh        ; L00_2D0E
  4531  dw 2D14h        ; L00_2D14
  4533  dw 67E5h        ; L06_67E5
  4535  db 0Ah

L06_4536:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:45FB, 06:7BFE
  4536  cd5e4f         CALL 4F5E             
  4539  cdaa16         CALL 16AA             
  453C  cd2b00         CALL 002B             
  453F  cdd631         CALL 31D6             
  4542  cd1a17         CALL 171A             
  4545  fdcb056e       BIT 5,(IY+5)          ; textflags
  4549  c8             RET Z                 
  454A  cdd10f         CALL 0FD1             
  454D  280d           JR Z,455C             
  454F  fe04           CP 04                 
  4551  c2b00e         JP NZ,0EB0            
  4554  3a66d0         LD A,(D066)           
  4557  fe01           CP 01                 
  4559  cab00e         JP Z,0EB0             
L06_455C:      ; vient de 06:454D
  455C  df             RST 18                
  455D  3a66d0         LD A,(D066)           
  4560  3d             DEC A                 
  4561  2007           JR NZ,456A            
  4563  3e08           LD A,08               
  4565  cd2a32         CALL 322A             
  4568  1819           JR 4583               

L06_456A:      ; vient de 06:4561
  456A  fdcb1b7e       BIT 7,(IY+27)         
  456E  f5             PUSH AF               
  456F  cd5831         CALL 3158             
  4572  fdcb1b56       BIT 2,(IY+27)         
  4576  c4c500         CALL NZ,00C5          
  4579  cdbe3d         CALL 3DBE             
  457C  f1             POP AF                
  457D  2804           JR Z,4583             
  457F  fdcb1bfe       SET 7,(IY+27)         
L06_4583:      ; vient de 06:4568, 06:457D
  4583  cd881d         CALL 1D88             
  4586  c9             RET                   

L06_4587:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:466B, 06:46B8, 06:7BF9
  4587  3a66d0         LD A,(D066)           
  458A  3d             DEC A                 
  458B  fdcb1b7e       BIT 7,(IY+27)         
  458F  f5             PUSH AF               
  4590  cd5831         CALL 3158             
  4593  fdcb1b56       BIT 2,(IY+27)         
  4597  c4c500         CALL NZ,00C5          
  459A  d7             RST 10                
  459B  d40520         CALL NC,2005          ; _delvar
  459E  f1             POP AF                
  459F  c8             RET Z                 
  45A0  fdcb1bfe       SET 7,(IY+27)         
  45A4  c9             RET                   

L06_45A5:      ; vient de 06:450A, 06:45C8, 06:4621
  45A5  3a66d0         LD A,(D066)           
  45A8  fe01           CP 01                 
  45AA  2006           JR NZ,45B2            
  45AC  1193c7         LD DE,C793            
  45AF  0600           LD B,00               
  45B1  c9             RET                   

L06_45B2:      ; vient de 06:45AA
  45B2  3d             DEC A                 
  45B3  cd5831         CALL 3158             
  45B6  d7             RST 10                
  45B7  d8             RET C                 
  45B8  e61f           AND 1F                
  45BA  fe00           CP 00                 
  45BC  c8             RET Z                 
  45BD  fe04           CP 04                 
  45BF  c8             RET Z                 
  45C0  cd0520         CALL 2005             ; _delvar
  45C3  37             SCF                   
  45C4  c9             RET                   

L06_45C5:      ; vient de 06:4604, 06:469E, 06:46DF, 06:46FF, 06:6735
  45C5  cd2c2d         CALL 2D2C             
  45C8  cda545         CALL 45A5             
  45CB  d8             RET C                 
  45CC  fe04           CP 04                 
  45CE  eb             EX DE,HL              
  45CF  78             LD A,B                
  45D0  f5             PUSH AF               
  45D1  c42a35         CALL NZ,352A          ; _ABS_MOV10TOOP1
  45D4  f1             POP AF                
  45D5  2016           JR NZ,45ED            
  45D7  d7             RST 10                
  45D8  2a0fc0         LD HL,(C00F)          ; _curRow
  45DB  e5             PUSH HL               
  45DC  cdb63c         CALL 3CB6             
  45DF  e1             POP HL                
  45E0  e5             PUSH HL               
  45E1  220fc0         LD (C00F),HL          ; _curRow
  45E4  cdae2c         CALL 2CAE             
  45E7  e1             POP HL                
  45E8  220fc0         LD (C00F),HL          ; _curRow
  45EB  af             XOR A                 
  45EC  c9             RET                   

L06_45ED:      ; vient de 06:45D5
  45ED  cd1679         CALL 7916             
  45F0  cdda78         CALL 78DA             
  45F3  97             SUB A                 
  45F4  c9             RET                   

L06_45F5:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:4673, 06:46BD
  45F5  21b405         LD HL,05B4            
  45F8  cd410f         CALL 0F41             
  45FB  cd3645         CALL 4536             
  45FE  cd670f         CALL 0F67             
  4601  cd8d4f         CALL 4F8D             
  4604  cdc545         CALL 45C5             
L06_4607:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:466E
  4607  cde854         CALL 54E8             
  460A  d8             RET C                 
  460B  f5             PUSH AF               
  460C  3a6cd0         LD A,(D06C)           
  460F  fe0a           CP 0A                 
  4611  2804           JR Z,4617             
  4613  3c             INC A                 
  4614  326cd0         LD (D06C),A           
L06_4617:      ; vient de 06:4611
  4617  f1             POP AF                
  4618  3266d0         LD (D066),A           
  461B  c9             RET                   

L06_461C:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:44EF
  461C  3e0a           LD A,0A               
L06_461E:      ; vient de 06:462E
  461E  3266d0         LD (D066),A           
  4621  cda545         CALL 45A5             
  4624  3a66d0         LD A,(D066)           
  4627  3007           JR NC,4630            
  4629  fe02           CP 02                 
  462B  2808           JR Z,4635             
  462D  3d             DEC A                 
  462E  18ee           JR 461E               

L06_4630:      ; vient de 06:4627
  4630  fe02           CP 02                 
  4632  2801           JR Z,4635             
  4634  3d             DEC A                 
L06_4635:      ; vient de 06:462B, 06:4632
  4635  326cd0         LD (D06C),A           
  4638  3e02           LD A,02               
  463A  3266d0         LD (D066),A           
  463D  c9             RET                   

L06_463E:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:451F, 06:4688
  463E  3e0a           LD A,0A               
L06_4640:      ; vient de 06:464D
  4640  f5             PUSH AF               
  4641  3d             DEC A                 
  4642  cd2231         CALL 3122             
  4645  d7             RST 10                
  4646  3802           JR C,464A             
  4648  f1             POP AF                
  4649  c9             RET                   

L06_464A:      ; vient de 06:4646
  464A  f1             POP AF                
  464B  3d             DEC A                 
  464C  c8             RET Z                 
  464D  18f1           JR 4640               

L06_464F:      ; routine de contexte, rangée comme première routine en 06:44FB
  464F  fe06           CP 06                 
  4651  2804           JR Z,4657             
  4653  fe04           CP 04                 
  4655  2050           JR NZ,46A7            
L06_4657:      ; vient de 06:4651
  4657  cd6e30         CALL 306E             
  465A  2017           JR NZ,4673            
  465C  3a66d0         LD A,(D066)           
  465F  3d             DEC A                 
  4660  c8             RET Z                 
  4661  cde854         CALL 54E8             
  4664  d0             RET NC                
  4665  cd5e4f         CALL 4F5E             
  4668  cd8d4f         CALL 4F8D             
  466B  cd8745         CALL 4587             
  466E  cd0746         CALL 4607             
  4671  1803           JR 4676               

L06_4673:      ; vient de 06:465A
  4673  cdf545         CALL 45F5             
L06_4676:      ; vient de 06:4671
  4676  fe0a           CP 0A                 
  4678  302a           JR NC,46A4            
  467A  3c             INC A                 
  467B  3266d0         LD (D066),A           
  467E  cde84c         CALL 4CE8             
  4681  3815           JR C,4698             
  4683  cde854         CALL 54E8             
  4686  380b           JR C,4693             
  4688  cd3e46         CALL 463E             
  468B  2166d0         LD HL,D066            
  468E  be             CP (HL)               
  468F  380a           JR C,469B             
  4691  2808           JR Z,469B             
L06_4693:      ; vient de 06:4686
  4693  cdb34e         CALL 4EB3             
  4696  1803           JR 469B               

L06_4698:      ; vient de 06:4681
  4698  320fc0         LD (C00F),A           ; _curRow
L06_469B:      ; vient de 06:468F, 06:4691, 06:4696
  469B  cd9647         CALL 4796             
  469E  cdc545         CALL 45C5             
L06_46A1:      ; vient de 06:46C5, 06:46C7, 06:46E7
  46A1  cd1c47         CALL 471C             
L06_46A4:      ; vient de 06:4678
  46A4  c30145         JP 4501               

L06_46A7:      ; vient de 06:4655
  46A7  fe03           CP 03                 
  46A9  203e           JR NZ,46E9            
  46AB  cd6e30         CALL 306E             
  46AE  200d           JR NZ,46BD            
  46B0  3a66d0         LD A,(D066)           
  46B3  b7             OR A                  
  46B4  c8             RET Z                 
  46B5  cd402e         CALL 2E40             
  46B8  cd8745         CALL 4587             
  46BB  1803           JR 46C0               

L06_46BD:      ; vient de 06:46AE
  46BD  cdf545         CALL 45F5             
L06_46C0:      ; vient de 06:46BB
  46C0  3a66d0         LD A,(D066)           
  46C3  fe01           CP 01                 
  46C5  28da           JR Z,46A1             
  46C7  38d8           JR C,46A1             
  46C9  3d             DEC A                 
  46CA  3266d0         LD (D066),A           
  46CD  cdfc4c         CALL 4CFC             
  46D0  3012           JR NC,46E4            
  46D2  3a66d0         LD A,(D066)           
  46D5  fe02           CP 02                 
  46D7  3803           JR C,46DC             
  46D9  cdac4e         CALL 4EAC             
L06_46DC:      ; vient de 06:46D7
  46DC  cd9647         CALL 4796             
  46DF  cdc545         CALL 45C5             
  46E2  1803           JR 46E7               

L06_46E4:      ; vient de 06:46D0
  46E4  320fc0         LD (C00F),A           ; _curRow
L06_46E7:      ; vient de 06:46E2
  46E7  18b8           JR 46A1               

L06_46E9:      ; vient de 06:46A9
  46E9  fec1           CP C1                 
  46EB  cad344         JP Z,44D3             
  46EE  fe16           CP 16                 
  46F0  c8             RET Z                 
  46F1  c3674c         JP 4C67               

L06_46F4:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:44F8
  46F4  3e01           LD A,01               
L06_46F6:      ; vient de 06:470F
  46F6  320fc0         LD (C00F),A           ; _curRow
  46F9  3266d0         LD (D066),A           
  46FC  cd9647         CALL 4796             
  46FF  cdc545         CALL 45C5             
  4702  cde854         CALL 54E8             
  4705  300d           JR NC,4714            
  4707  3a0fc0         LD A,(C00F)           ; _curRow
  470A  3c             INC A                 
  470B  213ed1         LD HL,D13E            
  470E  be             CP (HL)               
  470F  38e5           JR C,46F6             
  4711  cdb34e         CALL 4EB3             
L06_4714:      ; vient de 06:4705
  4714  3e02           LD A,02               
  4716  3266d0         LD (D066),A           
  4719  320fc0         LD (C00F),A           ; _curRow
L06_471C:      ; vient de 06:46A1, 06:661B, 06:673E
  471C  2a0fc0         LD HL,(C00F)          ; _curRow
  471F  e5             PUSH HL               
  4720  2a65d0         LD HL,(D065)          
  4723  e5             PUSH HL               
  4724  7c             LD A,H                
  4725  3c             INC A                 
  4726  210fc0         LD HL,C00F            ; adresse de _curRow
  4729  96             SUB (HL)              
  472A  3266d0         LD (D066),A           
  472D  210100         LD HL,0001            
  4730  220fc0         LD (C00F),HL          ; _curRow
  4733  cdc047         CALL 47C0             
  4736  3815           JR C,474D             
  4738  cd503c         CALL 3C50             
  473B  7e             LD A,(HL)             
  473C  fe1e           CP 1E                 
  473E  2808           JR Z,4748             
  4740  fe06           CP 06                 
  4742  2804           JR Z,4748             
  4744  3ed0           LD A,D0               
  4746  1802           JR 474A               

L06_4748:      ; vient de 06:473E, 06:4742
  4748  3e06           LD A,06               
L06_474A:      ; vient de 06:4746
  474A  cdb63f         CALL 3FB6             ; _putc
L06_474D:      ; vient de 06:4736, 06:4764, 06:476B
  474D  cdf054         CALL 54F0             
  4750  383b           JR C,478D             
  4752  34             INC (HL)              
  4753  3a0fc0         LD A,(C00F)           ; _curRow
  4756  3c             INC A                 
  4757  320fc0         LD (C00F),A           ; _curRow
  475A  3c             INC A                 
  475B  213ed1         LD HL,D13E            
  475E  be             CP (HL)               
  475F  280c           JR Z,476D             
  4761  cdc047         CALL 47C0             
  4764  38e7           JR C,474D             
  4766  3ed0           LD A,D0               
  4768  cdb63f         CALL 3FB6             ; _putc
  476B  18e0           JR 474D               

L06_476D:      ; vient de 06:475F
  476D  cdc047         CALL 47C0             
  4770  381b           JR C,478D             
  4772  210000         LD HL,0000            
  4775  2210c0         LD (C010),HL          ; _curCol
  4778  cd503c         CALL 3C50             
  477B  7e             LD A,(HL)             
  477C  fe1f           CP 1F                 
  477E  2808           JR Z,4788             
  4780  fe07           CP 07                 
  4782  2804           JR Z,4788             
  4784  3ed0           LD A,D0               
  4786  1802           JR 478A               

L06_4788:      ; vient de 06:477E, 06:4782
  4788  3e07           LD A,07               
L06_478A:      ; vient de 06:4786
  478A  cdb63f         CALL 3FB6             ; _putc
L06_478D:      ; vient de 06:4750, 06:4770
  478D  e1             POP HL                
  478E  2265d0         LD (D065),HL          
  4791  e1             POP HL                
  4792  220fc0         LD (C00F),HL          ; _curRow
  4795  c9             RET                   

L06_4796:      ; affiche « tMin » ; vient de 06:469B, 06:46DC, 06:46FC, 06:6732
  4796  3e01           LD A,01               
  4798  3210c0         LD (C010),A           ; _curCol
  479B  3a66d0         LD A,(D066)           
  479E  fe01           CP 01                 
  47A0  2008           JR NZ,47AA            
  47A2  217627         LD HL,2776            
  47A5  cdd03d         CALL 3DD0             ; _puts
  47A8  1812           JR 47BC               

L06_47AA:      ; vient de 06:47A0
  47AA  3e51           LD A,51               
  47AC  cdb63f         CALL 3FB6             ; _putc
  47AF  3e49           LD A,49               
  47B1  cdb63f         CALL 3FB6             ; _putc
  47B4  3a66d0         LD A,(D066)           
  47B7  c62f           ADD A,2F              
  47B9  cdb63f         CALL 3FB6             ; _putc
L06_47BC:      ; vient de 06:47A8
  47BC  cd536d         CALL 6D53             
  47BF  c9             RET                   

L06_47C0:      ; vient de 06:4733, 06:4761, 06:476D
  47C0  3e00           LD A,00               
  47C2  3210c0         LD (C010),A           ; _curCol
  47C5  3a66d0         LD A,(D066)           
  47C8  fe01           CP 01                 
  47CA  37             SCF                   
  47CB  c8             RET Z                 
  47CC  3d             DEC A                 
  47CD  cd2231         CALL 3122             
  47D0  d7             RST 10                
  47D1  c9             RET                   

L06_47D2:      ; vient de 06:4894, 06:4898, 06:49BE
  47D2  cd5f7b         CALL 7B5F             
L06_47D5:      ; installe le contexte 06:4850h : écran INTERPOLATE ; vient de 00:3F3E
  47D5  215048         LD HL,4850            
  47D8  cdcb07         CALL 07CB             
  47DB  213c00         LD HL,003C            
  47DE  cd2d22         CALL 222D             
  47E1  21e025         LD HL,25E0            
  47E4  cd0c4b         CALL 4B0C             
  47E7  cd0848         CALL 4808             
  47EA  21ce48         LD HL,48CE            
  47ED  22a7c1         LD (C1A7),HL          
L06_47F0:      ; 8 références
  47F0  cdca4b         CALL 4BCA             
  47F3  cdf054         CALL 54F0             
  47F6  dabf4b         JP C,4BBF             
  47F9  cd9a4a         CALL 4A9A             
  47FC  cabf4b         JP Z,4BBF             
  47FF  cd7f48         CALL 487F             
  4802  cd5c23         CALL 235C             
  4805  c3b44b         JP 4BB4               

L06_4808:      ; vient de 06:47E7, 06:729E
  4808  3e59           LD A,59               
  480A  cd7a3c         CALL 3C7A             
  480D  97             SUB A                 
  480E  32b0d1         LD (D1B0),A           
  4811  326cd0         LD (D06C),A           
  4814  3265d0         LD (D065),A           
  4817  3c             INC A                 
  4818  3266d0         LD (D066),A           
  481B  cd803c         CALL 3C80             
  481E  3e01           LD A,01               
L06_4820:      ; vient de 06:4845
  4820  320fc0         LD (C00F),A           ; _curRow
  4823  3266d0         LD (D066),A           
  4826  cd6f4a         CALL 4A6F             
  4829  3a6cd0         LD A,(D06C)           
  482C  fe00           CP 00                 
  482E  c4a848         CALL NZ,48A8          
  4831  3a0fc0         LD A,(C00F)           ; _curRow
  4834  fe06           CP 06                 
  4836  300f           JR NC,4847            
  4838  cd7948         CALL 4879             
  483B  3a0fc0         LD A,(C00F)           ; _curRow
  483E  2804           JR Z,4844             
  4840  fe02           CP 02                 
  4842  3003           JR NC,4847            
L06_4844:      ; vient de 06:483E
  4844  3c             INC A                 
  4845  18d9           JR 4820               

L06_4847:      ; vient de 06:4836, 06:4842
  4847  3e01           LD A,01               
  4849  3266d0         LD (D066),A           
  484C  320fc0         LD (C00F),A           ; _curRow
  484F  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  4850  dw 48CEh        ; L06_48CE
  4852  dw 2DC2h        ; L00_2DC2
  4854  dw 7B5Fh        ; L06_7B5F
  4856  dw 2D0Eh        ; L00_2D0E
  4858  dw 2D14h        ; L00_2D14
  485A  dw 67D8h        ; L06_67D8
  485C  db 0Ah

  485D  db 78h,81h,79h,81h,78h,82h,79h,82h,78h,00h,79h,00h

L06_4869:      ; vient de 06:48BD, 06:7B68
  4869  cd522e         CALL 2E52             
L06_486C:      ; vient de 06:7375
  486C  cd9916         CALL 1699             
  486F  cd7f48         CALL 487F             
  4872  cda823         CALL 23A8             
  4875  cd881d         CALL 1D88             
  4878  c9             RET                   

L06_4879:      ; vient de 06:4838, 06:487F, 06:4A7D
  4879  3ab4c1         LD A,(C1B4)           
  487C  fe0f           CP 0F                 
  487E  c9             RET                   

L06_487F:      ; vient de 06:47FF, 06:486F, 06:48AB
  487F  cd7948         CALL 4879             
  4882  3a66d0         LD A,(D066)           
  4885  280b           JR Z,4892             
  4887  fe03           CP 03                 
  4889  d26472         JP NC,7264            
  488C  a7             AND A                 
  488D  ca6472         JP Z,7264             
  4890  1809           JR 489B               

L06_4892:      ; vient de 06:4885
  4892  fe07           CP 07                 
  4894  d2d247         JP NC,47D2            
  4897  a7             AND A                 
  4898  cad247         JP Z,47D2             
L06_489B:      ; vient de 06:4890
  489B  07             RLCA                  
  489C  4f             LD C,A                
  489D  07             RLCA                  
  489E  07             RLCA                  
  489F  81             ADD A,C               
  48A0  4f             LD C,A                
  48A1  2a8dd2         LD HL,(D28D)          
  48A4  1189c0         LD DE,C089            ; adresse de _OP1
  48A7  c9             RET                   

L06_48A8:      ; 6 références
  48A8  cd2c2d         CALL 2D2C             
  48AB  cd7f48         CALL 487F             
  48AE  cd5c23         CALL 235C             
  48B1  cd1679         CALL 7916             
  48B4  c3da78         JP 78DA               

L06_48B7:      ; vient de 06:48F7, 06:496B, 06:49C9, 06:4A01, 06:72DF
  48B7  21b405         LD HL,05B4            
  48BA  cd410f         CALL 0F41             
  48BD  cd6948         CALL 4869             
  48C0  cda848         CALL 48A8             
  48C3  cd670f         CALL 0F67             
L06_48C6:      ; vient de 06:4A51
  48C6  cde854         CALL 54E8             
  48C9  d8             RET C                 
  48CA  326cd0         LD (D06C),A           
  48CD  c9             RET                   

L06_48CE:      ; routine de contexte, rangée comme première routine en 06:47EA
  48CE  f5             PUSH AF               
  48CF  c5             PUSH BC               
  48D0  fdcb0156       BIT 2,(IY+1)          
  48D4  ccf047         CALL Z,47F0           
  48D7  c1             POP BC                
  48D8  f1             POP AF                
  48D9  fe06           CP 06                 
  48DB  2804           JR Z,48E1             
  48DD  fe04           CP 04                 
  48DF  2075           JR NZ,4956            
L06_48E1:      ; vient de 06:48DB
  48E1  cd6e30         CALL 306E             
  48E4  2011           JR NZ,48F7            
  48E6  3a66d0         LD A,(D066)           
  48E9  fe05           CP 05                 
  48EB  c0             RET NZ                
  48EC  3265d0         LD (D065),A           
  48EF  cd402e         CALL 2E40             
  48F2  3a65d0         LD A,(D065)           
  48F5  180a           JR 4901               

L06_48F7:      ; vient de 06:48E4
  48F7  cdb748         CALL 48B7             
  48FA  cdec49         CALL 49EC             
  48FD  fe06           CP 06                 
  48FF  3052           JR NC,4953            
L06_4901:      ; vient de 06:48F5
  4901  3c             INC A                 
  4902  3266d0         LD (D066),A           
  4905  cde84c         CALL 4CE8             
  4908  3846           JR C,4950             
  490A  cde854         CALL 54E8             
  490D  3012           JR NC,4921            
  490F  cdb34e         CALL 4EB3             
  4912  97             SUB A                 
  4913  3210c0         LD (C010),A           ; _curCol
  4916  3ab0d1         LD A,(D1B0)           
  4919  fe05           CP 05                 
  491B  2024           JR NZ,4941            
  491D  3e07           LD A,07               
  491F  181d           JR 493E               

L06_4921:      ; vient de 06:490D
  4921  97             SUB A                 
  4922  3210c0         LD (C010),A           ; _curCol
  4925  3ab0d1         LD A,(D1B0)           
  4928  fe05           CP 05                 
  492A  200c           JR NZ,4938            
  492C  210fc0         LD HL,C00F            ; adresse de _curRow
  492F  35             DEC (HL)              
  4930  3ed0           LD A,D0               
  4932  cdb63f         CALL 3FB6             ; _putc
  4935  34             INC (HL)              
  4936  1809           JR 4941               

L06_4938:      ; vient de 06:492A
  4938  fe06           CP 06                 
  493A  2005           JR NZ,4941            
  493C  3ed0           LD A,D0               
L06_493E:      ; vient de 06:491F
  493E  cdb63f         CALL 3FB6             ; _putc
L06_4941:      ; vient de 06:491B, 06:4936, 06:493A
  4941  cd6f4a         CALL 4A6F             
  4944  cde854         CALL 54E8             
  4947  2802           JR Z,494B             
  4949  3008           JR NC,4953            
L06_494B:      ; vient de 06:4947
  494B  cda848         CALL 48A8             
  494E  1803           JR 4953               

L06_4950:      ; vient de 06:4908
  4950  320fc0         LD (C00F),A           ; _curRow
L06_4953:      ; 6 références
  4953  c3f047         JP 47F0               

L06_4956:      ; vient de 06:48DF
  4956  fe03           CP 03                 
  4958  2062           JR NZ,49BC            
L06_495A:      ; vient de 06:7309
  495A  cd6e30         CALL 306E             
  495D  200c           JR NZ,496B            
  495F  cde854         CALL 54E8             
  4962  d8             RET C                 
  4963  cca24a         CALL Z,4AA2           
  4966  cd402e         CALL 2E40             
  4969  1803           JR 496E               

L06_496B:      ; vient de 06:495D
  496B  cdb748         CALL 48B7             
L06_496E:      ; vient de 06:4969
  496E  3a66d0         LD A,(D066)           
  4971  fe02           CP 02                 
  4973  38de           JR C,4953             
  4975  3d             DEC A                 
  4976  3266d0         LD (D066),A           
  4979  fe04           CP 04                 
  497B  2004           JR NZ,4981            
  497D  97             SUB A                 
  497E  3265d0         LD (D065),A           
L06_4981:      ; vient de 06:497B
  4981  cdfc4c         CALL 4CFC             
  4984  3031           JR NC,49B7            
  4986  3ab0d1         LD A,(D1B0)           
  4989  fe05           CP 05                 
  498B  2018           JR NZ,49A5            
  498D  97             SUB A                 
  498E  3210c0         LD (C010),A           ; _curCol
  4991  3a0fc0         LD A,(C00F)           ; _curRow
  4994  f5             PUSH AF               
  4995  3a3ed1         LD A,(D13E)           
  4998  3d             DEC A                 
  4999  320fc0         LD (C00F),A           ; _curRow
  499C  3e07           LD A,07               
  499E  cdb63f         CALL 3FB6             ; _putc
  49A1  f1             POP AF                
  49A2  320fc0         LD (C00F),A           ; _curRow
L06_49A5:      ; vient de 06:498B
  49A5  3a66d0         LD A,(D066)           
  49A8  fe02           CP 02                 
  49AA  3803           JR C,49AF             
  49AC  cdac4e         CALL 4EAC             
L06_49AF:      ; vient de 06:49AA
  49AF  cd6f4a         CALL 4A6F             
  49B2  cda848         CALL 48A8             
  49B5  1803           JR 49BA               

L06_49B7:      ; vient de 06:4984
  49B7  320fc0         LD (C00F),A           ; _curRow
L06_49BA:      ; vient de 06:49B5
  49BA  1897           JR 4953               

L06_49BC:      ; vient de 06:4958
  49BC  fec1           CP C1                 
  49BE  cad247         JP Z,47D2             
  49C1  fe16           CP 16                 
  49C3  2018           JR NZ,49DD            
L06_49C5:      ; vient de 06:730E
  49C5  cd6e30         CALL 306E             
  49C8  c8             RET Z                 
  49C9  cdb748         CALL 48B7             
  49CC  cdec49         CALL 49EC             
  49CF  cddd5a         CALL 5ADD             
L06_49D2:      ; vient de 06:49DB
  49D2  cd4a64         CALL 644A             
  49D5  d25349         JP NC,4953            
  49D8  cd605b         CALL 5B60             
  49DB  18f5           JR 49D2               

L06_49DD:      ; vient de 06:49C3
  49DD  fea6           CP A6                 
  49DF  2815           JR Z,49F6             
L06_49E1:      ; vient de 06:7313
  49E1  cd5f4c         CALL 4C5F             
  49E4  fdcb056e       BIT 5,(IY+5)          ; textflags
  49E8  c4c44a         CALL NZ,4AC4          
  49EB  c9             RET                   

L06_49EC:      ; vient de 06:48FA, 06:49CC, 06:4A04
  49EC  cd9a4a         CALL 4A9A             
  49EF  c0             RET NZ                
  49F0  97             SUB A                 
  49F1  77             LD (HL),A             
  49F2  3a66d0         LD A,(D066)           
  49F5  c9             RET                   

L06_49F6:      ; vient de 06:49DF
  49F6  3a66d0         LD A,(D066)           
  49F9  fe05           CP 05                 
  49FB  300d           JR NC,4A0A            
L06_49FD:      ; vient de 06:4A14, 06:4A1C, 06:731D
  49FD  cd6e30         CALL 306E             
  4A00  c8             RET Z                 
  4A01  cdb748         CALL 48B7             
  4A04  cdec49         CALL 49EC             
  4A07  c3f047         JP 47F0               

L06_4A0A:      ; vient de 06:49FB
  4A0A  2004           JR NZ,4A10            
  4A0C  3e05           LD A,05               
  4A0E  1808           JR 4A18               

L06_4A10:      ; vient de 06:4A0A
  4A10  3a65d0         LD A,(D065)           
  4A13  a7             AND A                 
  4A14  20e7           JR NZ,49FD            
  4A16  3e04           LD A,04               
L06_4A18:      ; vient de 06:4A0E
  4A18  216cd0         LD HL,D06C            
  4A1B  be             CP (HL)               
  4A1C  30df           JR NC,49FD            
  4A1E  cdc44a         CALL 4AC4             
  4A21  21b405         LD HL,05B4            
  4A24  cd410f         CALL 0F41             
  4A27  cd402e         CALL 2E40             
  4A2A  21604a         LD HL,4A60            
  4A2D  22afc1         LD (C1AF),HL          
  4A30  3a66d0         LD A,(D066)           
  4A33  fe05           CP 05                 
  4A35  2801           JR Z,4A38             
  4A37  37             SCF                   
L06_4A38:      ; vient de 06:4A35
  4A38  2a8dd2         LD HL,(D28D)          
  4A3B  22dfc9         LD (C9DF),HL          
  4A3E  cd9038         CALL 3890             
  4A41  21142d         LD HL,2D14            
  4A44  22afc1         LD (C1AF),HL          
  4A47  3a66d0         LD A,(D066)           
  4A4A  32b0d1         LD (D1B0),A           
  4A4D  97             SUB A                 
  4A4E  3265d0         LD (D065),A           
  4A51  cdc648         CALL 48C6             
  4A54  cda84a         CALL 4AA8             
L06_4A57:      ; vient de 06:7381
  4A57  cda848         CALL 48A8             
  4A5A  cd670f         CALL 0F67             
  4A5D  c3f047         JP 47F0               

L06_4A60:      ; routine de contexte, rangée comme cinquième routine en 06:4A2A ; routine de contexte, rangée comme cinquième routine en 06:738A
  4A60  21142d         LD HL,2D14            
  4A63  22afc1         LD (C1AF),HL          
  4A66  cd063b         CALL 3B06             
  4A69  cdf047         CALL 47F0             
  4A6C  c3134d         JP 4D13               

L06_4A6F:      ; vient de 06:4826, 06:4941, 06:49AF, 06:671F
  4A6F  3e01           LD A,01               
  4A71  3210c0         LD (C010),A           ; _curCol
  4A74  3a66d0         LD A,(D066)           
  4A77  d601           SUB 01                
  4A79  07             RLCA                  
  4A7A  5f             LD E,A                
  4A7B  1600           LD D,00               
  4A7D  cd7948         CALL 4879             
  4A80  2805           JR Z,4A87             
  4A82  216548         LD HL,4865            
  4A85  1803           JR 4A8A               

L06_4A87:      ; vient de 06:4A80
  4A87  215d48         LD HL,485D            
L06_4A8A:      ; vient de 06:4A85
  4A8A  19             ADD HL,DE             
  4A8B  7e             LD A,(HL)             
  4A8C  cdb63f         CALL 3FB6             ; _putc
  4A8F  23             INC HL                
  4A90  7e             LD A,(HL)             
  4A91  b7             OR A                  
  4A92  2803           JR Z,4A97             
  4A94  cdb63f         CALL 3FB6             ; _putc
L06_4A97:      ; vient de 06:4A92
  4A97  c3536d         JP 6D53               

L06_4A9A:      ; vient de 06:47F9, 06:49EC
  4A9A  3a66d0         LD A,(D066)           
  4A9D  2165d0         LD HL,D065            
  4AA0  be             CP (HL)               
  4AA1  c9             RET                   

L06_4AA2:      ; vient de 06:4963
  4AA2  35             DEC (HL)              
  4AA3  f2a74a         JP P,4AA7             
  4AA6  34             INC (HL)              
L06_4AA7:      ; vient de 06:4AA3
  4AA7  c9             RET                   

L06_4AA8:      ; partie de l'écran écran INTERPOLATE (contexte 06:4850h) ; vient de 06:4A54
  4AA8  97             SUB A                 
  4AA9  3210c0         LD (C010),A           ; _curCol
  4AAC  cd503c         CALL 3C50             
  4AAF  7e             LD A,(HL)             
  4AB0  fe07           CP 07                 
  4AB2  c8             RET Z                 
  4AB3  fed0           CP D0                 
  4AB5  c8             RET Z                 
  4AB6  fe1f           CP 1F                 
  4AB8  2004           JR NZ,4ABE            
  4ABA  3e07           LD A,07               
  4ABC  1802           JR 4AC0               

L06_4ABE:      ; vient de 06:4AB8
  4ABE  3ed0           LD A,D0               
L06_4AC0:      ; vient de 06:4ABC
  4AC0  cdb63f         CALL 3FB6             ; _putc
  4AC3  c9             RET                   

L06_4AC4:      ; vient de 06:49E8, 06:4A1E, 06:7387
  4AC4  f5             PUSH AF               
  4AC5  3a3fd1         LD A,(D13F)           
  4AC8  f5             PUSH AF               
  4AC9  ed5b0fc0       LD DE,(C00F)          ; _curRow
  4ACD  3a3dd1         LD A,(D13D)           
L06_4AD0:      ; vient de 06:4AFF
  4AD0  320fc0         LD (C00F),A           ; _curRow
  4AD3  97             SUB A                 
  4AD4  3210c0         LD (C010),A           ; _curCol
  4AD7  32b0d1         LD (D1B0),A           
  4ADA  cd503c         CALL 3C50             
  4ADD  7e             LD A,(HL)             
  4ADE  fe06           CP 06                 
  4AE0  280c           JR Z,4AEE             
  4AE2  fe07           CP 07                 
  4AE4  280c           JR Z,4AF2             
  4AE6  fed0           CP D0                 
  4AE8  200d           JR NZ,4AF7            
  4AEA  3e20           LD A,20               
  4AEC  1806           JR 4AF4               

L06_4AEE:      ; vient de 06:4AE0
  4AEE  3e1e           LD A,1E               
  4AF0  1802           JR 4AF4               

L06_4AF2:      ; vient de 06:4AE4
  4AF2  3e1f           LD A,1F               
L06_4AF4:      ; vient de 06:4AEC, 06:4AF0
  4AF4  cdb63f         CALL 3FB6             ; _putc
L06_4AF7:      ; vient de 06:4AE8
  4AF7  3a0fc0         LD A,(C00F)           ; _curRow
  4AFA  3c             INC A                 
  4AFB  213ed1         LD HL,D13E            
  4AFE  be             CP (HL)               
  4AFF  dad04a         JP C,4AD0             
  4B02  ed530fc0       LD (C00F),DE          ; _curRow
  4B06  f1             POP AF                
  4B07  323fd1         LD (D13F),A           
  4B0A  f1             POP AF                
  4B0B  c9             RET                   

L06_4B0C:      ; écrit le titre d'un éditeur sur la première ligne ; 12 références
  4B0C  3e01           LD A,01               
  4B0E  323dd1         LD (D13D),A           
  4B11  110000         LD DE,0000            
  4B14  ed530fc0       LD (C00F),DE          ; _curRow
  4B18  cdd03d         CALL 3DD0             ; _puts
  4B1B  cdb63c         CALL 3CB6             
  4B1E  c9             RET                   

L06_4B1F:      ; affiche les lignes de la liste D069h (écrans de réglage comme WINDOW) ; vient de 00:2C0C, 06:5EC6
  4B1F  dde5           PUSH IX               
  4B21  dd2a69d0       LD IX,(D069)          
  4B25  3e01           LD A,01               
  4B27  320fc0         LD (C00F),A           ; _curRow
L06_4B2A:      ; vient de 06:4B49
  4B2A  97             SUB A                 
  4B2B  3210c0         LD (C010),A           ; _curCol
  4B2E  3a0fc0         LD A,(C00F)           ; _curRow
  4B31  213ed1         LD HL,D13E            
  4B34  be             CP (HL)               
  4B35  3017           JR NC,4B4E            
  4B37  dd7e00         LD A,(IX+0)           
  4B3A  3c             INC A                 
  4B3B  280e           JR Z,4B4B             
  4B3D  cd514b         CALL 4B51             
  4B40  110300         LD DE,0003            
  4B43  dd19           ADD IX,DE             
  4B45  210fc0         LD HL,C00F            ; adresse de _curRow
  4B48  34             INC (HL)              
  4B49  18df           JR 4B2A               

L06_4B4B:      ; vient de 06:4B3B
  4B4B  cdc23c         CALL 3CC2             
L06_4B4E:      ; vient de 06:4B35
  4B4E  dde1           POP IX                
  4B50  c9             RET                   

L06_4B51:      ; affiche une ligne de réglage : repère, libellé, =, valeur de la variable intégrée ; vient de 06:4B3D, 06:4C1A, 06:4C51, 06:5036, 06:506A
  4B51  97             SUB A                 
  4B52  3210c0         LD (C010),A           ; _curCol
  4B55  3a3ed1         LD A,(D13E)           
  4B58  3d             DEC A                 
  4B59  210fc0         LD HL,C00F            ; adresse de _curRow
  4B5C  be             CP (HL)               
  4B5D  200a           JR NZ,4B69            
  4B5F  dd7e03         LD A,(IX+3)           
  4B62  3c             INC A                 
  4B63  2814           JR Z,4B79             
  4B65  3e1f           LD A,1F               
  4B67  1812           JR 4B7B               

L06_4B69:      ; vient de 06:4B5D
  4B69  3a3dd1         LD A,(D13D)           
  4B6C  be             CP (HL)               
  4B6D  200a           JR NZ,4B79            
  4B6F  dd7efd         LD A,(IX-3)           
  4B72  3c             INC A                 
  4B73  2804           JR Z,4B79             
  4B75  3e1e           LD A,1E               
  4B77  1802           JR 4B7B               

L06_4B79:      ; vient de 06:4B63, 06:4B6D, 06:4B73
  4B79  3e20           LD A,20               
L06_4B7B:      ; vient de 06:4B67, 06:4B77
  4B7B  cdb63f         CALL 3FB6             ; _putc
  4B7E  dd6e01         LD L,(IX+1)           
  4B81  dd6602         LD H,(IX+2)           
  4B84  cdd03d         CALL 3DD0             ; _puts
  4B87  3e3d           LD A,3D               
  4B89  cdb63f         CALL 3FB6             ; _putc
  4B8C  cdbe3a         CALL 3ABE             
L06_4B8F:      ; vient de 06:4F9F
  4B8F  dd7e00         LD A,(IX+0)           
  4B92  cd2c39         CALL 392C             
  4B95  3e15           LD A,15               
  4B97  cdde2f         CALL 2FDE             
  4B9A  219fc0         LD HL,C09F            ; adresse de _OP3
  4B9D  cdac3a         CALL 3AAC             
  4BA0  c9             RET                   

L06_4BA1:      ; vient de 00:2C12
  4BA1  3e02           LD A,02               
  4BA3  1802           JR 4BA7               

L06_4BA5:      ; vient de 00:2C18, 06:5EC9
  4BA5  3e01           LD A,01               
L06_4BA7:      ; vient de 06:4BA3
  4BA7  320fc0         LD (C00F),A           ; _curRow
L06_4BAA:      ; vient de 06:4C2C, 06:4C59
  4BAA  cdca4b         CALL 4BCA             
  4BAD  2a69d0         LD HL,(D069)          
  4BB0  7e             LD A,(HL)             
  4BB1  cd2c39         CALL 392C             
L06_4BB4:      ; 6 références
  4BB4  cd202d         CALL 2D20             
L06_4BB7:      ; vient de 00:2D08, 06:405C, 06:43D6
  4BB7  3006           JR NC,4BBF            
  4BB9  cd8d4f         CALL 4F8D             
  4BBC  c3cd0e         JP 0ECD               

L06_4BBF:      ; 8 références
  4BBF  cddc2b         CALL 2BDC             
  4BC2  cdfd4e         CALL 4EFD             
  4BC5  fdcb05ae       RES 5,(IY+5)          ; textflags
  4BC9  c9             RET                   

L06_4BCA:      ; 10 références
  4BCA  cd824e         CALL 4E82             
  4BCD  cd274e         CALL 4E27             
  4BD0  fdcb05f6       SET 6,(IY+5)          ; textflags
  4BD4  cdde4b         CALL 4BDE             
  4BD7  2276d0         LD (D076),HL          
  4BDA  cd6230         CALL 3062             
  4BDD  c9             RET                   

L06_4BDE:      ; vient de 00:2ED6, 06:4BD4
  4BDE  cd8d4f         CALL 4F8D             
  4BE1  21cd0e         LD HL,0ECD            
  4BE4  cd410f         CALL 0F41             
  4BE7  211400         LD HL,0014            
  4BEA  cd791f         CALL 1F79             ; _CREATEEQU
  4BED  cd670f         CALL 0F67             
  4BF0  c9             RET                   

L06_4BF1:      ; vient de 00:2C1E
  4BF1  fe06           CP 06                 
  4BF3  2804           JR Z,4BF9             
  4BF5  fe04           CP 04                 
  4BF7  2036           JR NZ,4C2F            
L06_4BF9:      ; vient de 06:4BF3
  4BF9  cd6e30         CALL 306E             
  4BFC  c8             RET Z                 
  4BFD  cd704f         CALL 4F70             
  4C00  cd954f         CALL 4F95             
  4C03  dd7e03         LD A,(IX+3)           
  4C06  3c             INC A                 
  4C07  281b           JR Z,4C24             
  4C09  110300         LD DE,0003            
  4C0C  dd19           ADD IX,DE             
  4C0E  dd2269d0       LD (D069),IX          
  4C12  cde84c         CALL 4CE8             
  4C15  3808           JR C,4C1F             
  4C17  3210c0         LD (C010),A           ; _curCol
  4C1A  cd514b         CALL 4B51             
  4C1D  180d           JR 4C2C               

L06_4C1F:      ; vient de 06:4C15
  4C1F  320fc0         LD (C00F),A           ; _curRow
  4C22  1808           JR 4C2C               

L06_4C24:      ; vient de 06:4C07
  4C24  3ab4c1         LD A,(C1B4)           
  4C27  fe1a           CP 1A                 
  4C29  ca6c3b         JP Z,3B6C             
L06_4C2C:      ; vient de 06:4C1D, 06:4C22
  4C2C  c3aa4b         JP 4BAA               

L06_4C2F:      ; vient de 06:4BF7
  4C2F  fe03           CP 03                 
  4C31  2029           JR NZ,4C5C            
  4C33  cd6e30         CALL 306E             
  4C36  c8             RET Z                 
  4C37  cd704f         CALL 4F70             
  4C3A  cd954f         CALL 4F95             
  4C3D  dd7efd         LD A,(IX-3)           
  4C40  3c             INC A                 
  4C41  2816           JR Z,4C59             
  4C43  11fdff         LD DE,FFFD            
  4C46  dd19           ADD IX,DE             
  4C48  dd2269d0       LD (D069),IX          
  4C4C  cdfc4c         CALL 4CFC             
  4C4F  3005           JR NC,4C56            
  4C51  cd514b         CALL 4B51             
  4C54  1803           JR 4C59               

L06_4C56:      ; vient de 06:4C4F
  4C56  320fc0         LD (C00F),A           ; _curRow
L06_4C59:      ; vient de 06:4C41, 06:4C54
  4C59  c3aa4b         JP 4BAA               

L06_4C5C:      ; vient de 06:4C31
  4C5C  fe16           CP 16                 
  4C5E  c8             RET Z                 
L06_4C5F:      ; vient de 00:2C96, 06:49E1
  4C5F  f5             PUSH AF               
  4C60  c5             PUSH BC               
  4C61  cd674c         CALL 4C67             
  4C64  c1             POP BC                
  4C65  f1             POP AF                
  4C66  c9             RET                   

L06_4C67:      ; 11 références
  4C67  fe08           CP 08                 
  4C69  200a           JR NZ,4C75            
  4C6B  fdcb05ee       SET 5,(IY+5)          ; textflags
  4C6F  cd5902         CALL 0259             
  4C72  c3134d         JP 4D13               

L06_4C75:      ; vient de 06:4C69
  4C75  fe02           CP 02                 
  4C77  2005           JR NZ,4C7E            
  4C79  cde22b         CALL 2BE2             
  4C7C  1807           JR 4C85               

L06_4C7E:      ; vient de 06:4C77
  4C7E  fe01           CP 01                 
  4C80  200b           JR NZ,4C8D            
  4C82  cde82b         CALL 2BE8             
L06_4C85:      ; vient de 06:4C7C
  4C85  cd5e4d         CALL 4D5E             
L06_4C88:      ; 6 références
  4C88  fdcb05b6       RES 6,(IY+5)          ; textflags
  4C8C  c9             RET                   

L06_4C8D:      ; vient de 06:4C80
  4C8D  fe87           CP 87                 
  4C8F  2005           JR NZ,4C96            
  4C91  cdb94f         CALL 4FB9             
  4C94  18f2           JR 4C88               

L06_4C96:      ; vient de 06:4C8F
  4C96  fe88           CP 88                 
  4C98  2005           JR NZ,4C9F            
  4C9A  cdc74f         CALL 4FC7             
  4C9D  18e9           JR 4C88               

L06_4C9F:      ; vient de 06:4C98
  4C9F  fe0a           CP 0A                 
  4CA1  2007           JR NZ,4CAA            
  4CA3  cd884c         CALL 4C88             
  4CA6  cdee2b         CALL 2BEE             
  4CA9  c9             RET                   

L06_4CAA:      ; vient de 06:4CA1
  4CAA  fe09           CP 09                 
  4CAC  2015           JR NZ,4CC3            
  4CAE  cd884c         CALL 4C88             
L06_4CB1:      ; vient de 00:2C24
  4CB1  fdcb05a6       RES 4,(IY+5)          ; textflags
  4CB5  cdaa30         CALL 30AA             
  4CB8  c8             RET Z                 
  4CB9  fdcb05ee       SET 5,(IY+5)          ; textflags
  4CBD  cdfd4e         CALL 4EFD             
  4CC0  c35e4d         JP 4D5E               

L06_4CC3:      ; vient de 06:4CAC
  4CC3  fe17           CP 17                 
  4CC5  2004           JR NZ,4CCB            
  4CC7  cde05c         CALL 5CE0             
  4CCA  c9             RET                   

L06_4CCB:      ; vient de 06:4CC5
  4CCB  79             LD A,C                
  4CCC  b7             OR A                  
  4CCD  c8             RET Z                 
  4CCE  fe3a           CP 3A                 
  4CD0  2005           JR NZ,4CD7            
  4CD2  fdcb0e7e       BIT 7,(IY+14)         
  4CD6  c8             RET Z                 
L06_4CD7:      ; vient de 06:4CD0
  4CD7  fdcb05ee       SET 5,(IY+5)          ; textflags
  4CDB  fdcb0576       BIT 6,(IY+5)          ; textflags
  4CDF  c4134d         CALL NZ,4D13          
  4CE2  cd284d         CALL 4D28             
  4CE5  c3414d         JP 4D41               

L06_4CE8:      ; 9 références
  4CE8  3a0fc0         LD A,(C00F)           ; _curRow
  4CEB  3c             INC A                 
  4CEC  213ed1         LD HL,D13E            
  4CEF  be             CP (HL)               
  4CF0  d8             RET C                 
  4CF1  cdbf4e         CALL 4EBF             
  4CF4  cdc43a         CALL 3AC4             
  4CF7  cdac4e         CALL 4EAC             
  4CFA  97             SUB A                 
  4CFB  c9             RET                   

L06_4CFC:      ; 9 références
  4CFC  3a0fc0         LD A,(C00F)           ; _curRow
  4CFF  b7             OR A                  
  4D00  2806           JR Z,4D08             
  4D02  3d             DEC A                 
  4D03  213dd1         LD HL,D13D            
  4D06  be             CP (HL)               
  4D07  d0             RET NC                
L06_4D08:      ; vient de 06:4D00
  4D08  cdbf4e         CALL 4EBF             
  4D0B  cdd03a         CALL 3AD0             
  4D0E  cdb34e         CALL 4EB3             
  4D11  37             SCF                   
  4D12  c9             RET                   

L06_4D13:      ; vient de 00:2E4C, 06:4A6C, 06:4C72, 06:4CDF, 06:77F2
  4D13  cd884c         CALL 4C88             
L06_4D16:      ; vient de 00:2C2A
  4D16  cdbc30         CALL 30BC             
  4D19  cd274e         CALL 4E27             
  4D1C  cdb63c         CALL 3CB6             
L06_4D1F:      ; vient de 06:50AA
  4D1F  fdcb0e86       RES 0,(IY+14)         
L06_4D23:      ; met à 0 le bit 1 de (IY+14h) ; vient de 06:4DE2, 06:4F48, 06:4F56
  4D23  fdcb0e8e       RES 1,(IY+14)         
  4D27  c9             RET                   

L06_4D28:      ; vient de 00:2C30, 06:4CE2
  4D28  f5             PUSH AF               
  4D29  cdf42b         CALL 2BF4             
  4D2C  2811           JR Z,4D3F             
  4D2E  3aeac3         LD A,(C3EA)           
  4D31  f5             PUSH AF               
  4D32  fdcb05e6       SET 4,(IY+5)          ; textflags
  4D36  3e20           LD A,20               
  4D38  cd414d         CALL 4D41             
  4D3B  f1             POP AF                
  4D3C  32eac3         LD (C3EA),A           
L06_4D3F:      ; vient de 06:4D2C
  4D3F  f1             POP AF                
  4D40  c9             RET                   

L06_4D41:      ; vient de 00:2C36, 06:4CE5, 06:4D38
  4D41  4f             LD C,A                
  4D42  fdcb0566       BIT 4,(IY+5)          ; textflags
  4D46  200b           JR NZ,4D53            
  4D48  cdfa2b         CALL 2BFA             
  4D4B  c8             RET Z                 
  4D4C  79             LD A,C                
  4D4D  cd9a3a         CALL 3A9A             
  4D50  c35e4d         JP 4D5E               

L06_4D53:      ; vient de 06:4D46
  4D53  cd002c         CALL 2C00             
  4D56  c8             RET Z                 
  4D57  79             LD A,C                
  4D58  cd9a3a         CALL 3A9A             
  4D5B  cdfd4e         CALL 4EFD             
L06_4D5E:      ; 6 références
  4D5E  3a10c0         LD A,(C010)           ; _curCol
  4D61  b7             OR A                  
  4D62  2038           JR NZ,4D9C            
  4D64  2a0fc0         LD HL,(C00F)          ; _curRow
  4D67  2d             DEC L                 
  4D68  2614           LD H,14               
  4D6A  220fc0         LD (C00F),HL          ; _curRow
  4D6D  cdc250         CALL 50C2             
  4D70  ed5b63d0       LD DE,(D063)          
  4D74  cd0701         CALL 0107             
  4D77  2805           JR Z,4D7E             
  4D79  cd211c         CALL 1C21             ; _GETB_AHL
  4D7C  1802           JR 4D80               

L06_4D7E:      ; vient de 06:4D77
  4D7E  3e20           LD A,20               
L06_4D80:      ; vient de 06:4D7C
  4D80  cdc83c         CALL 3CC8             ; _putmap
  4D83  3e13           LD A,13               
  4D85  213fd1         LD HL,D13F            
  4D88  96             SUB (HL)              
  4D89  47             LD B,A                
  4D8A  cd6c4e         CALL 4E6C             
  4D8D  3ece           LD A,CE               
  4D8F  cd8e3a         CALL 3A8E             
  4D92  fdcb0ec6       SET 0,(IY+14)         
  4D96  3e14           LD A,14               
  4D98  3210c0         LD (C010),A           ; _curCol
  4D9B  c9             RET                   

L06_4D9C:      ; vient de 06:4D62
  4D9C  fe14           CP 14                 
  4D9E  204b           JR NZ,4DEB            
  4DA0  2a63d0         LD HL,(D063)          
  4DA3  ed5b60d0       LD DE,(D060)          
  4DA7  b7             OR A                  
  4DA8  ed52           SBC HL,DE             
  4DAA  110200         LD DE,0002            
  4DAD  cd0701         CALL 0107             
  4DB0  d8             RET C                 
  4DB1  f5             PUSH AF               
  4DB2  cd274e         CALL 4E27             
  4DB5  3ece           LD A,CE               
  4DB7  cdb63f         CALL 3FB6             ; _putc
  4DBA  fdcb0ec6       SET 0,(IY+14)         
  4DBE  cd503c         CALL 3C50             
  4DC1  23             INC HL                
  4DC2  3a10c0         LD A,(C010)           ; _curCol
  4DC5  d613           SUB 13                
  4DC7  ed44           NEG                   
  4DC9  47             LD B,A                
L06_4DCA:      ; vient de 06:4DCF
  4DCA  7e             LD A,(HL)             
  4DCB  23             INC HL                
  4DCC  cdb63f         CALL 3FB6             ; _putc
  4DCF  10f9           DJNZ 4DCA             
  4DD1  cdc250         CALL 50C2             
  4DD4  cd211c         CALL 1C21             ; _GETB_AHL
  4DD7  cdb63f         CALL 3FB6             ; _putc
  4DDA  f1             POP AF                
  4DDB  2008           JR NZ,4DE5            
  4DDD  23             INC HL                
  4DDE  7e             LD A,(HL)             
  4DDF  cdc83c         CALL 3CC8             ; _putmap
  4DE2  cd234d         CALL 4D23             
L06_4DE5:      ; vient de 06:4DDB
  4DE5  3e13           LD A,13               
  4DE7  3210c0         LD (C010),A           ; _curCol
  4DEA  c9             RET                   

L06_4DEB:      ; vient de 06:4D9E
  4DEB  fe13           CP 13                 
  4DED  201e           JR NZ,4E0D            
  4DEF  fdcb0e4e       BIT 1,(IY+14)         
  4DF3  c0             RET NZ                
  4DF4  fdcb0e46       BIT 0,(IY+14)         
  4DF8  c8             RET Z                 
  4DF9  2a63d0         LD HL,(D063)          
  4DFC  ed5b60d0       LD DE,(D060)          
  4E00  b7             OR A                  
  4E01  ed52           SBC HL,DE             
  4E03  110200         LD DE,0002            
  4E06  cd0701         CALL 0107             
  4E09  dc304e         CALL C,4E30           
  4E0C  c9             RET                   

L06_4E0D:      ; vient de 06:4DED
  4E0D  fe12           CP 12                 
  4E0F  c0             RET NZ                
  4E10  fdcb0e46       BIT 0,(IY+14)         
  4E14  c8             RET Z                 
  4E15  cd304e         CALL 4E30             
  4E18  2110c0         LD HL,C010            ; adresse de _curCol
  4E1B  34             INC (HL)              
  4E1C  3ece           LD A,CE               
  4E1E  cdc83c         CALL 3CC8             ; _putmap
  4E21  fdcb0ece       SET 1,(IY+14)         
  4E25  35             DEC (HL)              
  4E26  c9             RET                   

L06_4E27:      ; 9 références
  4E27  f5             PUSH AF               
  4E28  3a3fd1         LD A,(D13F)           
  4E2B  3210c0         LD (C010),A           ; _curCol
  4E2E  f1             POP AF                
  4E2F  c9             RET                   

L06_4E30:      ; vient de 06:4E09, 06:4E15
  4E30  2110c0         LD HL,C010            ; adresse de _curCol
  4E33  7e             LD A,(HL)             
  4E34  f5             PUSH AF               
  4E35  34             INC (HL)              
  4E36  213fd1         LD HL,D13F            
  4E39  96             SUB (HL)              
  4E3A  47             LD B,A                
  4E3B  cdc250         CALL 50C2             
  4E3E  cd211c         CALL 1C21             ; _GETB_AHL
  4E41  cdc83c         CALL 3CC8             ; _putmap
  4E44  cd6c4e         CALL 4E6C             
  4E47  ed5b5ad0       LD DE,(D05A)          
  4E4B  b7             OR A                  
  4E4C  ed52           SBC HL,DE             
  4E4E  110200         LD DE,0002            
  4E51  cd0701         CALL 0107             
  4E54  3010           JR NC,4E66            
  4E56  3a59d0         LD A,(D059)           
  4E59  2a5ad0         LD HL,(D05A)          
  4E5C  cd211c         CALL 1C21             ; _GETB_AHL
  4E5F  cd8e3a         CALL 3A8E             
  4E62  fdcb0e86       RES 0,(IY+14)         
L06_4E66:      ; vient de 06:4E54
  4E66  f1             POP AF                
  4E67  3c             INC A                 
  4E68  3210c0         LD (C010),A           ; _curCol
  4E6B  c9             RET                   

L06_4E6C:      ; vient de 06:4D8A, 06:4E44
  4E6C  3a5cd0         LD A,(D05C)           
  4E6F  2a5dd0         LD HL,(D05D)          
L06_4E72:      ; vient de 06:4E7F
  4E72  cdd718         CALL 18D7             ; _dec_ptr_ahl
  4E75  f5             PUSH AF               
  4E76  e5             PUSH HL               
  4E77  cd211c         CALL 1C21             ; _GETB_AHL
  4E7A  cd8e3a         CALL 3A8E             
  4E7D  e1             POP HL                
  4E7E  f1             POP AF                
  4E7F  10f1           DJNZ 4E72             
  4E81  c9             RET                   

L06_4E82:      ; 12 références
  4E82  3e01           LD A,01               
  4E84  3210c0         LD (C010),A           ; _curCol
  4E87  4f             LD C,A                
  4E88  cd503c         CALL 3C50             
  4E8B  0613           LD B,13               
L06_4E8D:      ; vient de 06:4EA0
  4E8D  7e             LD A,(HL)             
  4E8E  23             INC HL                
  4E8F  0c             INC C                 
  4E90  fe3d           CP 3D                 
  4E92  2810           JR Z,4EA4             
  4E94  fe3a           CP 3A                 
  4E96  280c           JR Z,4EA4             
  4E98  fe3f           CP 3F                 
  4E9A  2808           JR Z,4EA4             
  4E9C  fe7f           CP 7F                 
  4E9E  2804           JR Z,4EA4             
  4EA0  10eb           DJNZ 4E8D             
  4EA2  97             SUB A                 
  4EA3  c9             RET                   

L06_4EA4:      ; vient de 06:4E92, 06:4E96, 06:4E9A, 06:4E9E
  4EA4  79             LD A,C                
  4EA5  323fd1         LD (D13F),A           
  4EA8  3210c0         LD (C010),A           ; _curCol
  4EAB  c9             RET                   

L06_4EAC:      ; 15 références
  4EAC  0e1e           LD C,1E               
  4EAE  3a3dd1         LD A,(D13D)           
  4EB1  1811           JR 4EC4               

L06_4EB3:      ; 16 références
  4EB3  0e1f           LD C,1F               
  4EB5  1802           JR 4EB9               

L06_4EB7:      ; vient de 00:2C48, 06:691B, 06:6941
  4EB7  0e20           LD C,20               
L06_4EB9:      ; vient de 06:4EB5
  4EB9  3a3ed1         LD A,(D13E)           
  4EBC  3d             DEC A                 
  4EBD  1805           JR 4EC4               

L06_4EBF:      ; 8 références
  4EBF  3a0fc0         LD A,(C00F)           ; _curRow
  4EC2  0e20           LD C,20               
L06_4EC4:      ; 8 références
  4EC4  47             LD B,A                
  4EC5  3a3fd1         LD A,(D13F)           
  4EC8  f5             PUSH AF               
  4EC9  2a0fc0         LD HL,(C00F)          ; _curRow
  4ECC  e5             PUSH HL               
  4ECD  210fc0         LD HL,C00F            ; adresse de _curRow
  4ED0  70             LD (HL),B             
  4ED1  97             SUB A                 
  4ED2  3210c0         LD (C010),A           ; _curCol
  4ED5  79             LD A,C                
  4ED6  cdb63f         CALL 3FB6             ; _putc
  4ED9  e1             POP HL                
  4EDA  220fc0         LD (C00F),HL          ; _curRow
  4EDD  f1             POP AF                
  4EDE  323fd1         LD (D13F),A           
  4EE1  c9             RET                   

L06_4EE2:      ; vient de 06:50B3, 06:7C27
  4EE2  cd884c         CALL 4C88             
  4EE5  ed4b84c3       LD BC,(C384)          
L06_4EE9:      ; vient de 06:4EFB
  4EE9  79             LD A,C                
  4EEA  b0             OR B                  
  4EEB  2810           JR Z,4EFD             
  4EED  cd062c         CALL 2C06             
  4EF0  280b           JR Z,4EFD             
  4EF2  cdb63f         CALL 3FB6             ; _putc
  4EF5  c5             PUSH BC               
  4EF6  cd5e4d         CALL 4D5E             
  4EF9  c1             POP BC                
  4EFA  0b             DEC BC                
  4EFB  18ec           JR 4EE9               

L06_4EFD:      ; 9 références
  4EFD  3a10c0         LD A,(C010)           ; _curCol
  4F00  b7             OR A                  
  4F01  c8             RET Z                 
  4F02  f5             PUSH AF               
  4F03  cdc250         CALL 50C2             
  4F06  ed5b63d0       LD DE,(D063)          
L06_4F0A:      ; vient de 06:4F25
  4F0A  47             LD B,A                
  4F0B  3a10c0         LD A,(C010)           ; _curCol
  4F0E  fe14           CP 14                 
  4F10  78             LD A,B                
  4F11  2814           JR Z,4F27             
  4F13  cd0701         CALL 0107             
  4F16  283b           JR Z,4F53             
  4F18  f5             PUSH AF               
  4F19  e5             PUSH HL               
  4F1A  cd211c         CALL 1C21             ; _GETB_AHL
  4F1D  cdb63f         CALL 3FB6             ; _putc
  4F20  e1             POP HL                
  4F21  f1             POP AF                
  4F22  cdce18         CALL 18CE             ; _inc_ptr_ahl
  4F25  18e3           JR 4F0A               

L06_4F27:      ; vient de 06:4F11
  4F27  f5             PUSH AF               
  4F28  e5             PUSH HL               
  4F29  cd211c         CALL 1C21             ; _GETB_AHL
  4F2C  4f             LD C,A                
  4F2D  e1             POP HL                
  4F2E  f1             POP AF                
  4F2F  eb             EX DE,HL              
  4F30  b7             OR A                  
  4F31  ed52           SBC HL,DE             
  4F33  110200         LD DE,0002            
  4F36  cd0701         CALL 0107             
  4F39  3808           JR C,4F43             
  4F3B  fdcb0ece       SET 1,(IY+14)         
  4F3F  3ece           LD A,CE               
  4F41  1808           JR 4F4B               

L06_4F43:      ; vient de 06:4F39
  4F43  7d             LD A,L                
  4F44  b4             OR H                  
  4F45  280c           JR Z,4F53             
  4F47  79             LD A,C                
  4F48  cd234d         CALL 4D23             
L06_4F4B:      ; vient de 06:4F41
  4F4B  cdc83c         CALL 3CC8             ; _putmap
  4F4E  f1             POP AF                
  4F4F  3210c0         LD (C010),A           ; _curCol
  4F52  c9             RET                   

L06_4F53:      ; vient de 06:4F16, 06:4F45
  4F53  cdb63c         CALL 3CB6             
  4F56  cd234d         CALL 4D23             
  4F59  f1             POP AF                
  4F5A  3210c0         LD (C010),A           ; _curCol
  4F5D  c9             RET                   

L06_4F5E:      ; 6 références
  4F5E  cd5902         CALL 0259             
  4F61  fdcb0156       BIT 2,(IY+1)          
  4F65  c8             RET Z                 
  4F66  cd7430         CALL 3074             
  4F69  cd7a30         CALL 307A             
  4F6C  cdc80e         CALL 0EC8             
  4F6F  c9             RET                   

L06_4F70:      ; vient de 06:4BFD, 06:4C37, 06:4FDD
  4F70  fdcb05f6       SET 6,(IY+5)          ; textflags
  4F74  cd5e4f         CALL 4F5E             
  4F77  fdcb0166       BIT 4,(IY+1)          
  4F7B  200d           JR NZ,4F8A            
  4F7D  cdaa16         CALL 16AA             
  4F80  cdd631         CALL 31D6             
  4F83  2a69d0         LD HL,(D069)          
  4F86  7e             LD A,(HL)             
  4F87  cd2a32         CALL 322A             
L06_4F8A:      ; partie de l'écran éditeur des constantes (contexte 06:4363h) ; vient de 06:44BC, 06:4F7B
  4F8A  cd881d         CALL 1D88             
L06_4F8D:      ; reprise après une erreur, filet posé en 06:4FD7 ; 11 références
  4F8D  cdaa16         CALL 16AA             
  4F90  d7             RST 10                
  4F91  d40520         CALL NC,2005          ; _delvar
  4F94  c9             RET                   

L06_4F95:      ; vient de 06:4C00, 06:4C3A
  4F95  cd274e         CALL 4E27             
  4F98  cdbe3a         CALL 3ABE             
  4F9B  dd2a69d0       LD IX,(D069)          
  4F9F  c38f4b         JP 4B8F               

L06_4FA2:      ; vient de 00:2C60, 06:58DB
  4FA2  2a76d0         LD HL,(D076)          
L06_4FA5:      ; vient de 00:2C66
  4FA5  cd2522         CALL 2225             ; _RAM_PAGE_7
  4FA8  2b             DEC HL                
  4FA9  2b             DEC HL                
  4FAA  2b             DEC HL                
  4FAB  2b             DEC HL                
  4FAC  2b             DEC HL                
  4FAD  46             LD B,(HL)             
  4FAE  04             INC B                 
  4FAF  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
L06_4FB2:      ; vient de 06:4FB6
  4FB2  7e             LD A,(HL)             
  4FB3  2b             DEC HL                
  4FB4  12             LD (DE),A             
  4FB5  13             INC DE                
  4FB6  10fa           DJNZ 4FB2             
  4FB8  c9             RET                   

L06_4FB9:      ; vient de 00:2C6C, 06:4C91
  4FB9  fdcb0e86       RES 0,(IY+14)         
  4FBD  cddc2b         CALL 2BDC             
  4FC0  cd274e         CALL 4E27             
  4FC3  cdfd4e         CALL 4EFD             
  4FC6  c9             RET                   

L06_4FC7:      ; vient de 00:2C72, 06:4C9A, 06:4FD1
  4FC7  cd062c         CALL 2C06             
  4FCA  c8             RET Z                 
  4FCB  cdb63f         CALL 3FB6             ; _putc
  4FCE  cd5e4d         CALL 4D5E             
  4FD1  18f4           JR 4FC7               

L06_4FD3:      ; vient de 00:2DC2
  4FD3  cdfa3a         CALL 3AFA             
  4FD6  c9             RET                   

L06_4FD7:      ; vient de 00:2C78
  4FD7  218d4f         LD HL,4F8D            
  4FDA  cd410f         CALL 0F41             
  4FDD  cd704f         CALL 4F70             
  4FE0  cd670f         CALL 0F67             
  4FE3  c9             RET                   

L06_4FE4:      ; vient de 00:2C7E
  4FE4  3825           JR C,500B             
  4FE6  cdb03c         CALL 3CB0             
  4FE9  f2ac4e         JP P,4EAC             
  4FEC  3e07           LD A,07               
  4FEE  90             SUB B                 
  4FEF  47             LD B,A                
  4FF0  3a0fc0         LD A,(C00F)           ; _curRow
  4FF3  4f             LD C,A                
  4FF4  110300         LD DE,0003            
  4FF7  2a69d0         LD HL,(D069)          
L06_4FFA:      ; vient de 06:5003
  4FFA  78             LD A,B                
  4FFB  b9             CP C                  
  4FFC  3807           JR C,5005             
  4FFE  19             ADD HL,DE             
  4FFF  7e             LD A,(HL)             
  5000  3c             INC A                 
  5001  c8             RET Z                 
  5002  0c             INC C                 
  5003  18f5           JR 4FFA               

L06_5005:      ; vient de 06:4FFC
  5005  0e1f           LD C,1F               
  5007  78             LD A,B                
  5008  c3c44e         JP 4EC4               

L06_500B:      ; vient de 06:4FE4
  500B  3e07           LD A,07               
  500D  90             SUB B                 
  500E  47             LD B,A                
  500F  dd2a69d0       LD IX,(D069)          
  5013  3a0fc0         LD A,(C00F)           ; _curRow
  5016  4f             LD C,A                
  5017  110300         LD DE,0003            
L06_501A:      ; vient de 06:5025
  501A  0c             INC C                 
  501B  dd19           ADD IX,DE             
  501D  dd7e00         LD A,(IX+0)           
  5020  3c             INC A                 
  5021  2819           JR Z,503C             
  5023  79             LD A,C                
  5024  b8             CP B                  
  5025  20f3           JR NZ,501A            
  5027  2a0fc0         LD HL,(C00F)          ; _curRow
  502A  e5             PUSH HL               
  502B  3d             DEC A                 
  502C  320fc0         LD (C00F),A           ; _curRow
  502F  cdbf4e         CALL 4EBF             
  5032  210fc0         LD HL,C00F            ; adresse de _curRow
  5035  34             INC (HL)              
  5036  cd514b         CALL 4B51             
  5039  e1             POP HL                
  503A  1837           JR 5073               

L06_503C:      ; vient de 06:5021
  503C  3a3dd1         LD A,(D13D)           
  503F  3d             DEC A                 
  5040  47             LD B,A                
  5041  dd2a69d0       LD IX,(D069)          
  5045  3a0fc0         LD A,(C00F)           ; _curRow
  5048  4f             LD C,A                
  5049  11fdff         LD DE,FFFD            
L06_504C:      ; vient de 06:5056
  504C  0d             DEC C                 
  504D  dd19           ADD IX,DE             
  504F  dd7e00         LD A,(IX+0)           
  5052  3c             INC A                 
  5053  c8             RET Z                 
  5054  79             LD A,C                
  5055  b8             CP B                  
  5056  20f4           JR NZ,504C            
  5058  2a0fc0         LD HL,(C00F)          ; _curRow
  505B  e5             PUSH HL               
  505C  3c             INC A                 
  505D  320fc0         LD (C00F),A           ; _curRow
  5060  3af3c3         LD A,(C3F3)           
  5063  f5             PUSH AF               
  5064  cdbf4e         CALL 4EBF             
  5067  cdd03a         CALL 3AD0             
  506A  cd514b         CALL 4B51             
  506D  f1             POP AF                
  506E  32f3c3         LD (C3F3),A           
  5071  e1             POP HL                
  5072  2c             INC L                 
L06_5073:      ; vient de 06:503A
  5073  220fc0         LD (C00F),HL          ; _curRow
  5076  7c             LD A,H                
  5077  f5             PUSH AF               
  5078  cd824e         CALL 4E82             
  507B  f1             POP AF                
  507C  3210c0         LD (C010),A           ; _curCol
  507F  c9             RET                   

L06_5080:      ; routine de contexte, rangée comme quatrième routine en 06:54B0 ; routine de contexte, rangée comme quatrième routine en 06:6317
  5080  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
L06_5084:      ; vient de 00:2D0E
  5084  cd063b         CALL 3B06             
  5087  c9             RET                   

L06_5088:      ; vient de 00:2C84
  5088  cd8c50         CALL 508C             
  508B  c9             RET                   

L06_508C:      ; vient de 00:2C8A, 00:2D14, 06:5088
  508C  cd063b         CALL 3B06             
L06_508F:      ; vient de 00:2E3A
  508F  fdcb0156       BIT 2,(IY+1)          
  5093  2012           JR NZ,50A7            
  5095  cdaa16         CALL 16AA             
  5098  cdd430         CALL 30D4             
  509B  21b950         LD HL,50B9            
  509E  cd410f         CALL 0F41             
  50A1  cdda30         CALL 30DA             
  50A4  cd670f         CALL 0F67             
L06_50A7:      ; vient de 06:5093
  50A7  cddc2b         CALL 2BDC             
  50AA  cd1f4d         CALL 4D1F             
  50AD  cd274e         CALL 4E27             
  50B0  cd2300         CALL 0023             
  50B3  c2e24e         JP NZ,4EE2            
  50B6  c3fd4e         JP 4EFD               

L06_50B9:      ; reprise après une erreur, filet posé en 06:509B
  50B9  cd7a30         CALL 307A             
  50BC  cd8d4f         CALL 4F8D             
  50BF  c3cd0e         JP 0ECD               

L06_50C2:      ; rend dans A et HL les trois octets rangés en D05Fh ; vient de 06:4D6D, 06:4DD1, 06:4E3B, 06:4F03
  50C2  3a5fd0         LD A,(D05F)           
  50C5  2a60d0         LD HL,(D060)          
  50C8  c9             RET                   

  50C9  db FFh,00h,00h

  50CC  db "6i(7r("

  50D2  db FFh,00h,00h

L06_50D5:      ; vient de 06:5495
  50D5  af             XOR A                 
  50D6  327dd2         LD (D27D),A           
  50D9  cd2d17         CALL 172D             
  50DC  3a89c0         LD A,(C089)           ; _OP1
  50DF  e601           AND 01                
  50E1  2803           JR Z,50E6             
  50E3  cdfb16         CALL 16FB             
L06_50E6:      ; vient de 06:50E1
  50E6  cd4439         CALL 3944             
L06_50E9:      ; vient de 00:380C
  50E9  e5             PUSH HL               
  50EA  210100         LD HL,0001            
  50ED  cd4a39         CALL 394A             
  50F0  cd3e39         CALL 393E             
  50F3  ca090f         JP Z,0F09             
  50F6  e1             POP HL                
  50F7  e5             PUSH HL               
L06_50F8:      ; vient de 06:5107
  50F8  22c0c0         LD (C0C0),HL          ; _OP6
  50FB  cdc236         CALL 36C2             
  50FE  cd3e39         CALL 393E             
  5101  2006           JR NZ,5109            
  5103  2ac0c0         LD HL,(C0C0)          ; _OP6
  5106  2b             DEC HL                
  5107  18ef           JR 50F8               

L06_5109:      ; vient de 06:5101
  5109  3ac0c0         LD A,(C0C0)           ; _OP6
  510C  3d             DEC A                 
  510D  2034           JR NZ,5143            
  510F  cdea38         CALL 38EA             
  5112  e1             POP HL                
  5113  cd1851         CALL 5118             
  5116  1862           JR 517A               

L06_5118:      ; vient de 06:5113, 06:5148
  5118  2d             DEC L                 
  5119  4d             LD C,L                
  511A  41             LD B,C                
  511B  c5             PUSH BC               
  511C  cdd838         CALL 38D8             
  511F  cd3a37         CALL 373A             
  5122  cd4022         CALL 2240             
  5125  c1             POP BC                
L06_5126:      ; vient de 06:5230
  5126  c5             PUSH BC               
  5127  cd2112         CALL 1221             ; _OP1SET0
  512A  cdf616         CALL 16F6             
  512D  c4eb0f         CALL NZ,0FEB          
  5130  210100         LD HL,0001            
  5133  22c8c0         LD (C0C8),HL          ; _OP6+8
  5136  c1             POP BC                
L06_5137:      ; vient de 06:5140
  5137  c5             PUSH BC               
  5138  cdce36         CALL 36CE             
  513B  c1             POP BC                
  513C  21c8c0         LD HL,C0C8            ; adresse de _OP6+8
  513F  34             INC (HL)              
  5140  10f5           DJNZ 5137             
  5142  c9             RET                   

L06_5143:      ; vient de 06:510D
  5143  fe01           CP 01                 
  5145  2040           JR NZ,5187            
  5147  e1             POP HL                
  5148  cd1851         CALL 5118             
  514B  c5             PUSH BC               
  514C  210200         LD HL,0002            
  514F  cd4a39         CALL 394A             
  5152  cd7e35         CALL 357E             
  5155  cdf616         CALL 16F6             
  5158  200b           JR NZ,5165            
  515A  210100         LD HL,0001            
  515D  cd4436         CALL 3644             
  5160  cda439         CALL 39A4             ; _FPDIV
  5163  180c           JR 5171               

L06_5165:      ; vient de 06:5158
  5165  cd9c22         CALL 229C             
  5168  210100         LD HL,0001            
  516B  cd4a39         CALL 394A             
  516E  cd283a         CALL 3A28             
L06_5171:      ; vient de 06:5163
  5171  e1             POP HL                
  5172  2600           LD H,00               
  5174  cd1e38         CALL 381E             
  5177  cdea38         CALL 38EA             
L06_517A:      ; vient de 06:5116
  517A  cddb21         CALL 21DB             
  517D  cdf616         CALL 16F6             
  5180  c0             RET NZ                
  5181  3ec9           LD A,C9               
  5183  cd0839         CALL 3908             
  5186  c9             RET                   

L06_5187:      ; vient de 06:5145
  5187  6f             LD L,A                
  5188  e5             PUSH HL               
  5189  65             LD H,L                
  518A  cdd238         CALL 38D2             
  518D  e1             POP HL                
  518E  e5             PUSH HL               
  518F  7d             LD A,L                
L06_5190:      ; vient de 06:51C6
  5190  32c2c0         LD (C0C2),A           ; _OP6EXPL
  5193  2600           LD H,00               
  5195  6f             LD L,A                
  5196  2c             INC L                 
  5197  cd4a39         CALL 394A             
  519A  cdc90f         CALL 0FC9             
  519D  284e           JR Z,51ED             
  519F  cd8e3d         CALL 3D8E             
  51A2  210100         LD HL,0001            
  51A5  cd4436         CALL 3644             
  51A8  cda439         CALL 39A4             ; _FPDIV
L06_51AB:      ; vient de 06:51FC
  51AB  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  51AE  0601           LD B,01               
  51B0  4f             LD C,A                
  51B1  cd7238         CALL 3872             
  51B4  cd1c12         CALL 121C             ; _OP2SET0
  51B7  3e01           LD A,01               
L06_51B9:      ; vient de 06:51EB
  51B9  e1             POP HL                
  51BA  e5             PUSH HL               
  51BB  bd             CP L                  
  51BC  200a           JR NZ,51C8            
  51BE  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  51C1  fe01           CP 01                 
  51C3  2839           JR Z,51FE             
  51C5  3d             DEC A                 
  51C6  18c8           JR 5190               

L06_51C8:      ; vient de 06:51BC
  51C8  3c             INC A                 
  51C9  32c1c0         LD (C0C1),A           ; _OP6EXPM
  51CC  47             LD B,A                
  51CD  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  51D0  4f             LD C,A                
  51D1  c5             PUSH BC               
  51D2  3c             INC A                 
  51D3  b8             CP B                  
  51D4  2805           JR Z,51DB             
  51D6  cd6638         CALL 3866             
  51D9  1809           JR 51E4               

L06_51DB:      ; vient de 06:51D4
  51DB  cdc711         CALL 11C7             ; _op1set1
  51DE  cdf616         CALL 16F6             
  51E1  c4f10f         CALL NZ,0FF1          
L06_51E4:      ; vient de 06:51D9
  51E4  c1             POP BC                
  51E5  cd7238         CALL 3872             
  51E8  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  51EB  18cc           JR 51B9               

L06_51ED:      ; vient de 06:519D
  51ED  cd8639         CALL 3986             
  51F0  cd9c22         CALL 229C             
  51F3  210100         LD HL,0001            
  51F6  cd4a39         CALL 394A             
  51F9  cd283a         CALL 3A28             
  51FC  18ad           JR 51AB               

L06_51FE:      ; vient de 06:51C3
  51FE  cdea38         CALL 38EA             
  5201  cddb21         CALL 21DB             
  5204  3ed1           LD A,D1               
  5206  cd0839         CALL 3908             
  5209  cf             RST 08                
  520A  e1             POP HL                
  520B  d1             POP DE                
  520C  7b             LD A,E                
  520D  3d             DEC A                 
  520E  95             SUB L                 
  520F  ca1e11         JP Z,111E             ; _OP2TOOP1
  5212  67             LD H,A                
  5213  cd2d17         CALL 172D             
  5216  3a94c0         LD A,(C094)           ; _OP2
  5219  e601           AND 01                
  521B  c4fb16         CALL NZ,16FB          
  521E  e5             PUSH HL               
  521F  6b             LD L,E                
  5220  2d             DEC L                 
  5221  2600           LD H,00               
  5223  cdd838         CALL 38D8             
  5226  cd3a37         CALL 373A             
  5229  cd4022         CALL 2240             
  522C  cd4a22         CALL 224A             
  522F  c1             POP BC                
  5230  cd2651         CALL 5126             
  5233  c5             PUSH BC               
  5234  210100         LD HL,0001            
  5237  22c4c0         LD (C0C4),HL          ; _OP6+4
L06_523A:      ; vient de 06:524D
  523A  cdc836         CALL 36C8             
  523D  cdce36         CALL 36CE             
  5240  c1             POP BC                
  5241  0d             DEC C                 
  5242  280b           JR Z,524F             
  5244  c5             PUSH BC               
  5245  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
  5248  34             INC (HL)              
  5249  21c8c0         LD HL,C0C8            ; adresse de _OP6+8
  524C  34             INC (HL)              
  524D  18eb           JR 523A               

L06_524F:      ; vient de 06:5242
  524F  cddb21         CALL 21DB             
  5252  cdd716         CALL 16D7             
  5255  c3db21         JP 21DB               

L06_5258:      ; vient de 00:3740
  5258  cd1c12         CALL 121C             ; _OP2SET0
  525B  cd2112         CALL 1221             ; _OP1SET0
  525E  cdf616         CALL 16F6             
  5261  c4f10f         CALL NZ,0FF1          
  5264  df             RST 18                
  5265  3e10           LD A,10               
  5267  328cc0         LD (C08C),A           ; _OP1M
  526A  df             RST 18                
L06_526B:      ; vient de 06:5294, 06:52C9
  526B  cdf616         CALL 16F6             
  526E  2026           JR NZ,5296            
  5270  cd3e36         CALL 363E             
  5273  ef             RST 28                
  5274  cd7023         CALL 2370             
  5277  f7             RST 30                
  5278  111e00         LD DE,001E            
  527B  2ac0c0         LD HL,(C0C0)          ; _OP6
  527E  2b             DEC HL                
  527F  7c             LD A,H                
  5280  b5             OR L                  
  5281  ca0222         JP Z,2202             
  5284  22c0c0         LD (C0C0),HL          ; _OP6
  5287  cdbd23         CALL 23BD             
  528A  cd5423         CALL 2354             
  528D  cd8223         CALL 2382             
  5290  ef             RST 28                
  5291  cda023         CALL 23A0             
  5294  18d5           JR 526B               

L06_5296:      ; vient de 06:526E
  5296  df             RST 18                
  5297  cdc236         CALL 36C2             
  529A  3e70           LD A,70               
  529C  cdba38         CALL 38BA             
  529F  cd9c22         CALL 229C             
  52A2  cdf222         CALL 22F2             
  52A5  cd163a         CALL 3A16             
  52A8  113c00         LD DE,003C            
  52AB  2ac0c0         LD HL,(C0C0)          ; _OP6
  52AE  2b             DEC HL                
  52AF  7c             LD A,H                
  52B0  b5             OR L                  
  52B1  ca0222         JP Z,2202             
  52B4  22c0c0         LD (C0C0),HL          ; _OP6
  52B7  cde523         CALL 23E5             
  52BA  cdf222         CALL 22F2             
  52BD  cd9c22         CALL 229C             
  52C0  cd2223         CALL 2322             
  52C3  cd223a         CALL 3A22             
  52C6  cdba23         CALL 23BA             
  52C9  18a0           JR 526B               

L06_52CB:      ; vient de 06:5314, 06:5459
  52CB  cdac2b         CALL 2BAC             
  52CE  3ab4c1         LD A,(C1B4)           
  52D1  fe03           CP 03                 
  52D3  ca7a5f         JP Z,5F7A             
L06_52D6:      ; installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY ; vient de 00:3ECC, 06:572A
  52D6  21ef52         LD HL,52EF            
  52D9  cdcb07         CALL 07CB             
  52DC  fdcb03be       RES 7,(IY+3)          ; graphflags
  52E0  cdee3d         CALL 3DEE             ; _clrScrn
  52E3  215626         LD HL,2656            
  52E6  cd0c4b         CALL 4B0C             
  52E9  215026         LD HL,2650            
  52EC  c3935f         JP 5F93               

; descripteur de contexte : 6 routines puis 1 octet
  52EF  dw 5312h        ; L06_5312
  52F1  dw 2DC2h        ; L00_2DC2
  52F3  dw 2BACh        ; L00_2BAC
  52F5  dw 2D0Eh        ; L00_2D0E
  52F7  dw 2D14h        ; L00_2D14
  52F9  dw 5311h        ; L06_5311
  52FB  db 0Ah

L06_52FC:      ; vient de 06:5DD2
  52FC  213b26         LD HL,263B            
L06_52FF:      ; vient de 06:5F93
  52FF  3e01           LD A,01               
  5301  320fc0         LD (C00F),A           ; _curRow
  5304  97             SUB A                 
  5305  3210c0         LD (C010),A           ; _curCol
  5308  cdd03d         CALL 3DD0             ; _puts
  530B  cd536d         CALL 6D53             
  530E  cdbe3a         CALL 3ABE             
L06_5311:
  5311  c9             RET                   

L06_5312:      ; partie de l'écran saisie des systèmes SIMULT et des polynômes POLY (contexte 06:52EFh)
  5312  fec1           CP C1                 
  5314  cacb52         JP Z,52CB             
  5317  fe06           CP 06                 
  5319  2804           JR Z,531F             
  531B  fe04           CP 04                 
  531D  205b           JR NZ,537A            
L06_531F:      ; vient de 06:5319
  531F  cd6e30         CALL 306E             
  5322  c8             RET Z                 
  5323  cd8353         CALL 5383             
  5326  3ab4c1         LD A,(C1B4)           
  5329  fe03           CP 03                 
  532B  cabd5f         JP Z,5FBD             
  532E  1c             INC E                 
  532F  d5             PUSH DE               
  5330  cd881d         CALL 1D88             
  5333  e1             POP HL                
  5334  cd131f         CALL 1F13             
  5337  2a93d2         LD HL,(D293)          
  533A  2295d2         LD (D295),HL          
  533D  cd4022         CALL 2240             
  5340  cda65f         CALL 5FA6             
L06_5343:      ; vient de 06:577D
  5343  cd8061         CALL 6180             
  5346  cdee3d         CALL 3DEE             ; _clrScrn
  5349  3e4e           LD A,4E               
  534B  cdf63b         CALL 3BF6             
L06_534E:      ; vient de 06:5667
  534E  cd9355         CALL 5593             
  5351  21af53         LD HL,53AF            
  5354  22a7c1         LD (C1A7),HL          
  5357  21b867         LD HL,67B8            
  535A  22b1c1         LD (C1B1),HL          
  535D  3e01           LD A,01               
  535F  3266d0         LD (D066),A           
  5362  323dd1         LD (D13D),A           
  5365  320fc0         LD (C00F),A           ; _curRow
L06_5368:      ; vient de 06:5401
  5368  cdcc55         CALL 55CC             
L06_536B:      ; vient de 06:53F6
  536B  cdca4b         CALL 4BCA             
  536E  cdf054         CALL 54F0             
  5371  dabf4b         JP C,4BBF             
  5374  cd8555         CALL 5585             
  5377  c3b44b         JP 4BB4               

L06_537A:      ; vient de 00:2CDE, 06:4375, 06:531D, 06:683E
  537A  fe03           CP 03                 
  537C  c8             RET Z                 
  537D  fe16           CP 16                 
  537F  c2674c         JP NZ,4C67            
  5382  c9             RET                   

L06_5383:      ; partie de l'écran saisie des systèmes SIMULT et des polynômes POLY (contexte 06:52EFh) ; vient de 06:5323
  5383  cd522e         CALL 2E52             
  5386  cd9916         CALL 1699             
  5389  cd6a14         CALL 146A             
  538C  201e           JR NZ,53AC            
  538E  cde411         CALL 11E4             ; _OP2SET2
  5391  cd1910         CALL 1019             
  5394  3816           JR C,53AC             
  5396  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  539A  2101fc         LD HL,FC01            
  539D  b7             OR A                  
  539E  ed52           SBC HL,DE             
  53A0  380a           JR C,53AC             
  53A2  cdda3c         CALL 3CDA             ; _CONVOP1
  53A5  32b0d1         LD (D1B0),A           
  53A8  3e1e           LD A,1E               
  53AA  bb             CP E                  
  53AB  d0             RET NC                
L06_53AC:      ; vient de 06:538C, 06:5394, 06:53A0
  53AC  c39c0e         JP 0E9C               

L06_53AF:      ; routine de contexte, rangée comme première routine en 06:5351
  53AF  f5             PUSH AF               
  53B0  c5             PUSH BC               
  53B1  fdcb0156       BIT 2,(IY+1)          
  53B5  ccfc53         CALL Z,53FC           
  53B8  c1             POP BC                
  53B9  f1             POP AF                
  53BA  fe06           CP 06                 
  53BC  2804           JR Z,53C2             
  53BE  fe04           CP 04                 
  53C0  2042           JR NZ,5404            
L06_53C2:      ; vient de 06:53BC
  53C2  cd6e30         CALL 306E             
  53C5  c8             RET Z                 
  53C6  cdf854         CALL 54F8             
  53C9  21b0d1         LD HL,D1B0            
  53CC  be             CP (HL)               
  53CD  2802           JR Z,53D1             
  53CF  302b           JR NC,53FC            
L06_53D1:      ; vient de 06:53CD
  53D1  3c             INC A                 
  53D2  3266d0         LD (D066),A           
  53D5  cde84c         CALL 4CE8             
  53D8  381f           JR C,53F9             
  53DA  cdae61         CALL 61AE             
  53DD  2022           JR NZ,5401            
  53DF  3ab0d1         LD A,(D1B0)           
  53E2  2166d0         LD HL,D066            
  53E5  be             CP (HL)               
  53E6  d4b34e         CALL NC,4EB3          
  53E9  cd2b56         CALL 562B             
  53EC  3a6cd0         LD A,(D06C)           
  53EF  2166d0         LD HL,D066            
  53F2  be             CP (HL)               
  53F3  d44455         CALL NC,5544          
L06_53F6:      ; vient de 06:53FF, 06:543D
  53F6  c36b53         JP 536B               

L06_53F9:      ; vient de 06:53D8, 06:5428
  53F9  320fc0         LD (C00F),A           ; _curRow
L06_53FC:      ; vient de 06:53B5, 06:53CF, 06:541F, 06:5450, 06:5474
  53FC  cdae61         CALL 61AE             
  53FF  28f5           JR Z,53F6             
L06_5401:      ; vient de 06:53DD, 06:542D
  5401  c36853         JP 5368               

L06_5404:      ; vient de 06:53C0
  5404  fe03           CP 03                 
  5406  2037           JR NZ,543F            
  5408  cd6e30         CALL 306E             
  540B  200a           JR NZ,5417            
  540D  cde854         CALL 54E8             
  5410  d8             RET C                 
  5411  c8             RET Z                 
  5412  cd402e         CALL 2E40             
  5415  1803           JR 541A               

L06_5417:      ; vient de 06:540B
  5417  cdf854         CALL 54F8             
L06_541A:      ; vient de 06:5415
  541A  3a66d0         LD A,(D066)           
  541D  fe01           CP 01                 
  541F  28db           JR Z,53FC             
  5421  3d             DEC A                 
  5422  3266d0         LD (D066),A           
  5425  cdfc4c         CALL 4CFC             
  5428  30cf           JR NC,53F9            
  542A  cdae61         CALL 61AE             
  542D  20d2           JR NZ,5401            
  542F  3a66d0         LD A,(D066)           
  5432  fe02           CP 02                 
  5434  d4ac4e         CALL NC,4EAC          
  5437  cd2b56         CALL 562B             
  543A  cd4455         CALL 5544             
  543D  18b7           JR 53F6               

L06_543F:      ; vient de 06:5406
  543F  fe16           CP 16                 
  5441  2014           JR NZ,5457            
  5443  cd6e30         CALL 306E             
  5446  c8             RET Z                 
  5447  cdf854         CALL 54F8             
  544A  cddd5a         CALL 5ADD             
L06_544D:      ; vient de 06:5455
  544D  cd4a64         CALL 644A             
  5450  30aa           JR NC,53FC            
  5452  cd605b         CALL 5B60             
  5455  18f6           JR 544D               

L06_5457:      ; vient de 06:5441
  5457  fec1           CP C1                 
  5459  cacb52         JP Z,52CB             
  545C  fe8c           CP 8C                 
  545E  ca5256         JP Z,5652             
  5461  fea6           CP A6                 
  5463  c2674c         JP NZ,4C67            
  5466  cd6e30         CALL 306E             
  5469  c8             RET Z                 
  546A  cdf854         CALL 54F8             
  546D  3ab0d1         LD A,(D1B0)           
  5470  216cd0         LD HL,D06C            
  5473  be             CP (HL)               
  5474  d2fc53         JP NC,53FC            
  5477  cd8d4f         CALL 4F8D             
  547A  fdcb037e       BIT 7,(IY+3)          ; graphflags
  547E  2805           JR Z,5485             
  5480  cd8057         CALL 5780             
  5483  181f           JR 54A4               

L06_5485:      ; vient de 06:547E
  5485  214b57         LD HL,574B            
  5488  22afc1         LD (C1AF),HL          
  548B  21b405         LD HL,05B4            
  548E  cd410f         CALL 0F41             
  5491  cd5423         CALL 2354             
  5494  d7             RST 10                
  5495  cdd550         CALL 50D5             
  5498  cd4f22         CALL 224F             
  549B  cd670f         CALL 0F67             
  549E  2a93d2         LD HL,(D293)          
  54A1  2295d2         LD (D295),HL          
L06_54A4:      ; vient de 06:5483
  54A4  21d67b         LD HL,7BD6            
  54A7  22abc1         LD (C1AB),HL          
  54AA  21cb67         LD HL,67CB            
  54AD  22b1c1         LD (C1B1),HL          
  54B0  218050         LD HL,5080            
  54B3  22adc1         LD (C1AD),HL          
  54B6  cd8561         CALL 6185             
  54B9  cdee3d         CALL 3DEE             ; _clrScrn
  54BC  3e4f           LD A,4F               
  54BE  cdf63b         CALL 3BF6             
  54C1  cd9355         CALL 5593             
  54C4  cd5423         CALL 2354             
  54C7  d7             RST 10                
  54C8  eb             EX DE,HL              
  54C9  78             LD A,B                
  54CA  cd211c         CALL 1C21             ; _GETB_AHL
  54CD  326cd0         LD (D06C),A           
  54D0  cd6a56         CALL 566A             
  54D3  fdcb03fe       SET 7,(IY+3)          ; graphflags
  54D7  219b56         LD HL,569B            
  54DA  22a7c1         LD (C1A7),HL          
  54DD  3e01           LD A,01               
  54DF  3266d0         LD (D066),A           
  54E2  320fc0         LD (C00F),A           ; _curRow
  54E5  c3c956         JP 56C9               

L06_54E8:      ; 15 références
  54E8  3a66d0         LD A,(D066)           
  54EB  216cd0         LD HL,D06C            
  54EE  be             CP (HL)               
  54EF  c9             RET                   

L06_54F0:      ; 6 références
  54F0  3a6cd0         LD A,(D06C)           
  54F3  2166d0         LD HL,D066            
  54F6  be             CP (HL)               
  54F7  c9             RET                   

L06_54F8:      ; vient de 06:53C6, 06:5417, 06:5447, 06:546A
  54F8  21b405         LD HL,05B4            
  54FB  cd410f         CALL 0F41             
  54FE  cd0d55         CALL 550D             
  5501  cd4455         CALL 5544             
  5504  cd670f         CALL 0F67             
  5507  cde854         CALL 54E8             
  550A  d8             RET C                 
  550B  77             LD (HL),A             
  550C  c9             RET                   

L06_550D:      ; vient de 06:54FE
  550D  cd522e         CALL 2E52             
  5510  fdcb056e       BIT 5,(IY+5)          ; textflags
  5514  c8             RET Z                 
  5515  cd2c55         CALL 552C             
  5518  cd8f61         CALL 618F             
  551B  3a66d0         LD A,(D066)           
  551E  0600           LD B,00               
  5520  4f             LD C,A                
  5521  cd8e34         CALL 348E             
  5524  ed5b95d2       LD DE,(D295)          
  5528  cd7c34         CALL 347C             
  552B  c9             RET                   

L06_552C:      ; vient de 06:5515, 06:5655
  552C  fdcb037e       BIT 7,(IY+3)          ; graphflags
  5530  c8             RET Z                 
  5531  fdcb03be       RES 7,(IY+3)          ; graphflags
  5535  210100         LD HL,0001            
  5538  2295d2         LD (D295),HL          
  553B  cdd121         CALL 21D1             
  553E  cdcc21         CALL 21CC             
  5541  c34522         JP 2245               

L06_5544:      ; vient de 06:53F3, 06:543A, 06:5501, 06:5627, 06:675A
  5544  cd2c2d         CALL 2D2C             
  5547  cd8555         CALL 5585             
  554A  cd1679         CALL 7916             
  554D  c3da78         JP 78DA               

L06_5550:      ; 8 références
  5550  cd0e62         CALL 620E             
  5553  1803           JR 5558               

L06_5555:      ; 7 références
  5555  cd8555         CALL 5585             
L06_5558:      ; vient de 06:5553
  5558  cd2c2d         CALL 2D2C             
  555B  cd4f6b         CALL 6B4F             
  555E  2189c0         LD HL,C089            ; adresse de _OP1
  5561  118ad1         LD DE,D18A            
  5564  cd2611         CALL 1126             ; _MOV10B
  5567  23             INC HL                
  5568  cd2611         CALL 1126             ; _MOV10B
  556B  3e13           LD A,13               
L06_556D:      ; vient de 06:6D8A
  556D  2189c0         LD HL,C089            ; adresse de _OP1
  5570  cb46           BIT 0,(HL)            
  5572  2008           JR NZ,557C            
  5574  cdb82b         CALL 2BB8             
  5577  219fc0         LD HL,C09F            ; adresse de _OP3
  557A  1806           JR 5582               

L06_557C:      ; vient de 06:5572
  557C  cdbe2b         CALL 2BBE             
  557F  2149d1         LD HL,D149            
L06_5582:      ; vient de 06:557A
  5582  c3da78         JP 78DA               

L06_5585:      ; vient de 06:5374, 06:5547, 06:5555, 06:5809
  5585  cd5423         CALL 2354             
  5588  d7             RST 10                
  5589  78             LD A,B                
  558A  2a66d0         LD HL,(D066)          
  558D  2600           LD H,00               
  558F  cd9c38         CALL 389C             
  5592  c9             RET                   

L06_5593:      ; vient de 06:534E, 06:54C1
  5593  210000         LD HL,0000            
  5596  220fc0         LD (C00F),HL          ; _curRow
  5599  3e61           LD A,61               
  559B  cdc055         CALL 55C0             
  559E  3e78           LD A,78               
  55A0  cdb63f         CALL 3FB6             ; _putc
  55A3  3e5e           LD A,5E               
  55A5  cdc055         CALL 55C0             
  55A8  3ab0d1         LD A,(D1B0)           
  55AB  fe03           CP 03                 
  55AD  380a           JR C,55B9             
  55AF  3e2b           LD A,2B               
  55B1  cdb63f         CALL 3FB6             ; _putc
  55B4  3ece           LD A,CE               
  55B6  cdb63f         CALL 3FB6             ; _putc
L06_55B9:      ; vient de 06:55AD
  55B9  211325         LD HL,2513            
  55BC  cdd03d         CALL 3DD0             ; _puts
  55BF  c9             RET                   

L06_55C0:      ; vient de 06:559B, 06:55A5, 06:624C, 06:6251
  55C0  cdb63f         CALL 3FB6             ; _putc
  55C3  3ab0d1         LD A,(D1B0)           
L06_55C6:      ; vient de 00:2BD6, 06:563F, 06:625F, 06:62A7
  55C6  0680           LD B,80               
  55C8  cdc42b         CALL 2BC4             
  55CB  c9             RET                   

L06_55CC:      ; vient de 06:5368, 06:6265
  55CC  2a65d0         LD HL,(D065)          
  55CF  e5             PUSH HL               
  55D0  7c             LD A,H                
  55D1  3c             INC A                 
  55D2  2a0fc0         LD HL,(C00F)          ; _curRow
  55D5  e5             PUSH HL               
  55D6  95             SUB L                 
  55D7  3266d0         LD (D066),A           
  55DA  3e01           LD A,01               
L06_55DC:      ; vient de 06:5608
  55DC  320fc0         LD (C00F),A           ; _curRow
  55DF  cd1656         CALL 5616             
  55E2  3a0fc0         LD A,(C00F)           ; _curRow
  55E5  fe02           CP 02                 
  55E7  3008           JR NC,55F1            
  55E9  3a66d0         LD A,(D066)           
  55EC  fe02           CP 02                 
  55EE  d4ac4e         CALL NC,4EAC          
L06_55F1:      ; vient de 06:55E7
  55F1  3a66d0         LD A,(D066)           
  55F4  21b0d1         LD HL,D1B0            
  55F7  be             CP (HL)               
  55F8  2802           JR Z,55FC             
  55FA  3011           JR NC,560D            
L06_55FC:      ; vient de 06:55F8
  55FC  3c             INC A                 
  55FD  3266d0         LD (D066),A           
  5600  3a0fc0         LD A,(C00F)           ; _curRow
  5603  3c             INC A                 
  5604  213ed1         LD HL,D13E            
  5607  be             CP (HL)               
  5608  38d2           JR C,55DC             
  560A  cdb34e         CALL 4EB3             
L06_560D:      ; vient de 06:55FA
  560D  e1             POP HL                
  560E  220fc0         LD (C00F),HL          ; _curRow
  5611  e1             POP HL                
  5612  2265d0         LD (D065),HL          
  5615  c9             RET                   

L06_5616:      ; vient de 06:55DF
  5616  3ab4c1         LD A,(C1B4)           
  5619  fe03           CP 03                 
  561B  ca6a62         JP Z,626A             
  561E  cd2b56         CALL 562B             
  5621  cde854         CALL 54E8             
  5624  2801           JR Z,5627             
  5626  d0             RET NC                
L06_5627:      ; vient de 06:5624
  5627  cd4455         CALL 5544             
  562A  c9             RET                   

L06_562B:      ; vient de 06:53E9, 06:5437, 06:561E, 06:6750
  562B  3ab0d1         LD A,(D1B0)           
  562E  3c             INC A                 
  562F  2166d0         LD HL,D066            
  5632  96             SUB (HL)              
  5633  5f             LD E,A                
  5634  3e01           LD A,01               
  5636  3210c0         LD (C010),A           ; _curCol
  5639  3e61           LD A,61               
L06_563B:      ; vient de 06:5650
  563B  cdb63f         CALL 3FB6             ; _putc
  563E  7b             LD A,E                
  563F  cdc655         CALL 55C6             
  5642  c3536d         JP 6D53               

L06_5645:      ; vient de 06:5675, 06:56C1, 06:5707, 06:6748
  5645  3a66d0         LD A,(D066)           
  5648  5f             LD E,A                
  5649  3e01           LD A,01               
  564B  3210c0         LD (C010),A           ; _curCol
  564E  3e78           LD A,78               
  5650  18e9           JR 563B               

L06_5652:      ; vient de 06:545E
  5652  cd402e         CALL 2E40             
  5655  cd2c55         CALL 552C             
  5658  cd5423         CALL 2354             
  565B  d7             RST 10                
  565C  fe05           CP 05                 
  565E  ccfa37         CALL Z,37FA           
  5661  cda65f         CALL 5FA6             
  5664  cd803c         CALL 3C80             
  5667  c34e53         JP 534E               

L06_566A:      ; vient de 06:54D0
  566A  3e01           LD A,01               
  566C  3266d0         LD (D066),A           
  566F  323dd1         LD (D13D),A           
L06_5672:      ; vient de 06:5695
  5672  320fc0         LD (C00F),A           ; _curRow
  5675  cd4556         CALL 5645             
  5678  cd5555         CALL 5555             
  567B  cd5423         CALL 2354             
  567E  d7             RST 10                
  567F  eb             EX DE,HL              
  5680  78             LD A,B                
  5681  cd211c         CALL 1C21             ; _GETB_AHL
  5684  2166d0         LD HL,D066            
  5687  be             CP (HL)               
  5688  2810           JR Z,569A             
  568A  34             INC (HL)              
  568B  3a0fc0         LD A,(C00F)           ; _curRow
  568E  3c             INC A                 
  568F  213ed1         LD HL,D13E            
  5692  be             CP (HL)               
  5693  2802           JR Z,5697             
  5695  18db           JR 5672               

L06_5697:      ; vient de 06:5693
  5697  cdb34e         CALL 4EB3             
L06_569A:      ; vient de 06:5688
  569A  c9             RET                   

L06_569B:      ; routine de contexte, rangée comme première routine en 06:54D7
  569B  fe06           CP 06                 
  569D  2804           JR Z,56A3             
  569F  fe04           CP 04                 
  56A1  203a           JR NZ,56DD            
L06_56A3:      ; vient de 06:569D
  56A3  cd1865         CALL 6518             
  56A6  cd5555         CALL 5555             
  56A9  cde854         CALL 54E8             
  56AC  301b           JR NC,56C9            
  56AE  3c             INC A                 
  56AF  3266d0         LD (D066),A           
  56B2  cde84c         CALL 4CE8             
  56B5  380f           JR C,56C6             
  56B7  3a66d0         LD A,(D066)           
  56BA  21b0d1         LD HL,D1B0            
  56BD  be             CP (HL)               
  56BE  dcb34e         CALL C,4EB3           
  56C1  cd4556         CALL 5645             
  56C4  1803           JR 56C9               

L06_56C6:      ; vient de 06:56B5
  56C6  320fc0         LD (C00F),A           ; _curRow
L06_56C9:      ; 6 références
  56C9  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  56CD  cd5555         CALL 5555             
  56D0  cd0465         CALL 6504             
  56D3  cd824e         CALL 4E82             
  56D6  cdbe3a         CALL 3ABE             
  56D9  cdb83a         CALL 3AB8             
  56DC  c9             RET                   

L06_56DD:      ; vient de 06:56A1
  56DD  fe03           CP 03                 
  56DF  2031           JR NZ,5712            
  56E1  cd1865         CALL 6518             
  56E4  cd5555         CALL 5555             
  56E7  cde854         CALL 54E8             
  56EA  3803           JR C,56EF             
  56EC  326cd0         LD (D06C),A           
L06_56EF:      ; vient de 06:56EA
  56EF  3a66d0         LD A,(D066)           
  56F2  fe01           CP 01                 
  56F4  2819           JR Z,570F             
  56F6  3d             DEC A                 
  56F7  3266d0         LD (D066),A           
  56FA  cdfc4c         CALL 4CFC             
  56FD  300d           JR NC,570C            
  56FF  3a66d0         LD A,(D066)           
  5702  fe02           CP 02                 
  5704  d4ac4e         CALL NC,4EAC          
  5707  cd4556         CALL 5645             
  570A  1803           JR 570F               

L06_570C:      ; vient de 06:56FD
  570C  320fc0         LD (C00F),A           ; _curRow
L06_570F:      ; vient de 06:56F4, 06:570A
  570F  c3c956         JP 56C9               

L06_5712:      ; vient de 06:56DF
  5712  fe16           CP 16                 
  5714  200d           JR NZ,5723            
  5716  cddd5a         CALL 5ADD             
L06_5719:      ; vient de 06:5721
  5719  cd4a64         CALL 644A             
  571C  30ab           JR NC,56C9            
  571E  cd605b         CALL 5B60             
  5721  18f6           JR 5719               

L06_5723:      ; vient de 06:5714
  5723  fec1           CP C1                 
  5725  2006           JR NZ,572D            
  5727  cdd67b         CALL 7BD6             
  572A  c3d652         JP 52D6               

L06_572D:      ; vient de 06:5725
  572D  feaa           CP AA                 
  572F  2013           JR NZ,5744            
  5731  cd5555         CALL 5555             
  5734  cdf464         CALL 64F4             
  5737  cde85a         CALL 5AE8             
L06_573A:      ; vient de 06:5742
  573A  cdb257         CALL 57B2             
  573D  308a           JR NC,56C9            
  573F  cd605b         CALL 5B60             
  5742  18f6           JR 573A               

L06_5744:      ; vient de 06:572F
  5744  fe8e           CP 8E                 
  5746  2044           JR NZ,578C            
  5748  cd8057         CALL 5780             
L06_574B:      ; routine de contexte, rangée comme cinquième routine en 06:5485
  574B  3ab0d1         LD A,(D1B0)           
  574E  3c             INC A                 
  574F  326cd0         LD (D06C),A           
  5752  3e01           LD A,01               
  5754  3266d0         LD (D066),A           
  5757  cd203c         CALL 3C20             
  575A  fdcb05f6       SET 6,(IY+5)          ; textflags
  575E  cd5902         CALL 0259             
  5761  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  5765  21ac2b         LD HL,2BAC            
  5768  22abc1         LD (C1AB),HL          
  576B  210e2d         LD HL,2D0E            
  576E  22adc1         LD (C1AD),HL          
  5771  21b867         LD HL,67B8            
  5774  22b1c1         LD (C1B1),HL          
  5777  21142d         LD HL,2D14            
  577A  22afc1         LD (C1AF),HL          
  577D  c34353         JP 5343               

L06_5780:      ; vient de 06:5480, 06:5748
  5780  cddb21         CALL 21DB             
  5783  cdd621         CALL 21D6             
  5786  cd4f22         CALL 224F             
  5789  c34a22         JP 224A               

L06_578C:      ; vient de 06:5746, 06:6433
  578C  fe02           CP 02                 
  578E  2005           JR NZ,5795            
  5790  cdec57         CALL 57EC             
  5793  1807           JR 579C               

L06_5795:      ; vient de 06:578E
  5795  fe01           CP 01                 
  5797  2008           JR NZ,57A1            
  5799  cdf757         CALL 57F7             
L06_579C:      ; vient de 06:5793, 06:57A8, 06:57B0
  579C  fdcb05b6       RES 6,(IY+5)          ; textflags
  57A0  c9             RET                   

L06_57A1:      ; vient de 06:5797
  57A1  fe87           CP 87                 
  57A3  2005           JR NZ,57AA            
  57A5  cd1058         CALL 5810             
  57A8  18f2           JR 579C               

L06_57AA:      ; vient de 06:57A3
  57AA  fe88           CP 88                 
  57AC  c0             RET NZ                
  57AD  cd2258         CALL 5822             
  57B0  18ea           JR 579C               

L06_57B2:      ; vient de 06:573A
  57B2  3808           JR C,57BC             
  57B4  cdd37a         CALL 7AD3             
  57B7  cd7e5b         CALL 5B7E             
  57BA  1814           JR 57D0               

L06_57BC:      ; vient de 06:57B2
  57BC  216264         LD HL,6462            
  57BF  cd410f         CALL 0F41             
  57C2  cd7e10         CALL 107E             ; _OP1TOOP4
  57C5  3e04           LD A,04               
  57C7  cd4a7c         CALL 7C4A             
  57CA  cdd257         CALL 57D2             
  57CD  cd670f         CALL 0F67             
L06_57D0:      ; vient de 06:57BA
  57D0  97             SUB A                 
  57D1  c9             RET                   

L06_57D2:      ; vient de 06:57CA
  57D2  cf             RST 08                
  57D3  cd7823         CALL 2378             
  57D6  cd9222         CALL 2292             
  57D9  d7             RST 10                
  57DA  e61f           AND 1F                
  57DC  fe04           CP 04                 
  57DE  2806           JR Z,57E6             
  57E0  cde016         CALL 16E0             
  57E3  cab00e         JP Z,0EB0             
L06_57E6:      ; vient de 06:57DE
  57E6  cd1e11         CALL 111E             ; _OP2TOOP1
  57E9  c3e464         JP 64E4               

L06_57EC:      ; vient de 06:5790
  57EC  fdcb0e66       BIT 4,(IY+14)         
  57F0  c8             RET Z                 
  57F1  2a40d1         LD HL,(D140)          
  57F4  2b             DEC HL                
  57F5  1809           JR 5800               

L06_57F7:      ; vient de 06:5799
  57F7  fdcb0e6e       BIT 5,(IY+14)         
  57FB  c8             RET Z                 
  57FC  2a40d1         LD HL,(D140)          
  57FF  23             INC HL                
L06_5800:      ; vient de 06:57F5, 06:5820, 06:582B
  5800  2240d1         LD (D140),HL          
  5803  cd824e         CALL 4E82             
  5806  cdb83a         CALL 3AB8             
  5809  cd8555         CALL 5585             
  580C  cdd02b         CALL 2BD0             
  580F  c9             RET                   

L06_5810:      ; vient de 06:57A5
  5810  fdcb0e66       BIT 4,(IY+14)         
  5814  c8             RET Z                 
  5815  cd824e         CALL 4E82             
  5818  210000         LD HL,0000            
  581B  5f             LD E,A                
  581C  97             SUB A                 
  581D  57             LD D,A                
  581E  ed52           SBC HL,DE             
  5820  18de           JR 5800               

L06_5822:      ; vient de 06:57AD, 06:582E
  5822  fdcb0e6e       BIT 5,(IY+14)         
  5826  c8             RET Z                 
  5827  2a40d1         LD HL,(D140)          
  582A  23             INC HL                
  582B  cd0058         CALL 5800             
  582E  18f2           JR 5822               

L06_5830:      ; éditeur de programmes : titre PROGRAM et saisie du nom ; installe le contexte 06:586Ch : éditeur de programmes ; vient de 00:3EF6
  5830  213200         LD HL,0032            
  5833  cdba3e         CALL 3EBA             
  5836  216c58         LD HL,586C            
  5839  cddc07         CALL 07DC             
  583C  fdcb09c6       SET 0,(IY+9)          ; onflags
  5840  cdee3d         CALL 3DEE             ; _clrScrn
  5843  217d26         LD HL,267D            
  5846  cd0c4b         CALL 4B0C             
  5849  cdb104         CALL 04B1             
  584C  3015           JR NC,5863            
  584E  0600           LD B,00               
  5850  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
L06_5853:      ; vient de 06:585B
  5853  71             LD (HL),C             
  5854  23             INC HL                
  5855  04             INC B                 
  5856  e5             PUSH HL               
  5857  cdb104         CALL 04B1             
  585A  e1             POP HL                
  585B  38f6           JR C,5853             
  585D  78             LD A,B                
  585E  328ac0         LD (C08A),A           ; _OP1EXPM
  5861  1840           JR 58A3               

L06_5863:      ; vient de 06:584C
  5863  3e2a           LD A,2A               
  5865  cd7a3c         CALL 3C7A             
  5868  cdd25d         CALL 5DD2             
  586B  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  586C  dw 5879h        ; L06_5879
  586E  dw 5AADh        ; L06_5AAD
  5870  dw 5A74h        ; L06_5A74
  5872  dw 5AAAh        ; L06_5AAA
  5874  dw 5AAAh        ; L06_5AAA
  5876  dw 5AB0h        ; L06_5AB0
  5878  db 0Eh

L06_5879:      ; partie de l'écran éditeur de programmes (contexte 06:586Ch)
  5879  fdcb1e46       BIT 0,(IY+30)         
  587D  287b           JR Z,58FA             
  587F  cdea5d         CALL 5DEA             
  5882  d0             RET NC                
  5883  cd7e5d         CALL 5D7E             
  5886  daa40e         JP C,0EA4             
  5889  fe12           CP 12                 
  588B  2816           JR Z,58A3             
  588D  fe15           CP 15                 
  588F  c2b00e         JP NZ,0EB0            
  5892  21cd0e         LD HL,0ECD            
  5895  cd410f         CALL 0F41             
  5898  210000         LD HL,0000            
  589B  cd941f         CALL 1F94             ; _CREATEPROG
  589E  cd670f         CALL 0F67             
  58A1  181e           JR 58C1               

L06_58A3:      ; vient de 06:5861, 06:588B
  58A3  d7             RST 10                
  58A4  cd621b         CALL 1B62             
  58A7  cad50e         JP Z,0ED5             
  58AA  f5             PUSH AF               
  58AB  c5             PUSH BC               
  58AC  d5             PUSH DE               
  58AD  e5             PUSH HL               
  58AE  21fdd6         LD HL,D6FD            
  58B1  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  58B4  cdc724         CALL 24C7             
  58B7  2004           JR NZ,58BD            
  58B9  af             XOR A                 
  58BA  32fdd6         LD (D6FD),A           
L06_58BD:      ; vient de 06:58B7
  58BD  e1             POP HL                
  58BE  d1             POP DE                
  58BF  c1             POP BC                
  58C0  f1             POP AF                
L06_58C1:      ; vient de 06:58A1
  58C1  cd5902         CALL 0259             
  58C4  2276d0         LD (D076),HL          
  58C7  cd7c2b         CALL 2B7C             
  58CA  3e2b           LD A,2B               
  58CC  cdf63b         CALL 3BF6             
  58CF  cd803c         CALL 3C80             
  58D2  210007         LD HL,0700            
  58D5  220fc0         LD (C00F),HL          ; _curRow
  58D8  cd0d01         CALL 010D             
  58DB  cda24f         CALL 4FA2             
  58DE  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  58E1  cd943a         CALL 3A94             ; _putps
  58E4  cdbc3c         CALL 3CBC             
  58E7  cd0d01         CALL 010D             
  58EA  fdcb1e46       BIT 0,(IY+30)         
  58EE  2004           JR NZ,58F4            
  58F0  cde030         CALL 30E0             
  58F3  c9             RET                   

L06_58F4:      ; vient de 06:58EE
  58F4  cdc106         CALL 06C1             
  58F7  c3b030         JP 30B0               

L06_58FA:      ; vient de 06:587D
  58FA  fe06           CP 06                 
  58FC  201d           JR NZ,591B            
  58FE  cd5d02         CALL 025D             
  5901  fdcb0566       BIT 4,(IY+5)          ; textflags
  5905  200f           JR NZ,5916            
L06_5907:      ; vient de 06:5911
  5907  cd062c         CALL 2C06             
  590A  280a           JR Z,5916             
  590C  cdb63f         CALL 3FB6             ; _putc
  590F  fed6           CP D6                 
  5911  20f4           JR NZ,5907            
  5913  c3b030         JP 30B0               

L06_5916:      ; vient de 06:5905, 06:590A
  5916  3ed6           LD A,D6               
  5918  c3ce30         JP 30CE               

L06_591B:      ; vient de 06:58FC
  591B  fe02           CP 02                 
  591D  ca8030         JP Z,3080             
  5920  fe01           CP 01                 
  5922  ca8630         JP Z,3086             
  5925  fe03           CP 03                 
  5927  ca8c30         JP Z,308C             
  592A  fe04           CP 04                 
  592C  ca9230         JP Z,3092             
  592F  fe87           CP 87                 
  5931  ca9830         JP Z,3098             
  5934  fe88           CP 88                 
  5936  ca9e30         JP Z,309E             
  5939  fe9f           CP 9F                 
  593B  200d           JR NZ,594A            
  593D  3a3ed1         LD A,(D13E)           
  5940  3d             DEC A                 
  5941  47             LD B,A                
L06_5942:      ; vient de 06:5947
  5942  c5             PUSH BC               
  5943  cd822b         CALL 2B82             
  5946  c1             POP BC                
  5947  10f9           DJNZ 5942             
  5949  c9             RET                   

L06_594A:      ; vient de 06:593B
  594A  fe9e           CP 9E                 
  594C  200d           JR NZ,595B            
  594E  3a3ed1         LD A,(D13E)           
  5951  3d             DEC A                 
  5952  47             LD B,A                
L06_5953:      ; vient de 06:5958
  5953  c5             PUSH BC               
  5954  cd882b         CALL 2B88             
  5957  c1             POP BC                
  5958  10f9           DJNZ 5953             
  595A  c9             RET                   

L06_595B:      ; vient de 06:594C
  595B  fe0a           CP 0A                 
  595D  caa430         JP Z,30A4             
  5960  fe09           CP 09                 
  5962  200a           JR NZ,596E            
  5964  fdcb05a6       RES 4,(IY+5)          ; textflags
  5968  cdaa30         CALL 30AA             
  596B  c3b030         JP 30B0               

L06_596E:      ; vient de 06:5962
  596E  fe08           CP 08                 
  5970  2013           JR NZ,5985            
  5972  cd5b5a         CALL 5A5B             
L06_5975:      ; vient de 06:5983
  5975  cd8e2b         CALL 2B8E             
  5978  cab030         JP Z,30B0             
  597B  fed6           CP D6                 
  597D  cab030         JP Z,30B0             
  5980  cdaa30         CALL 30AA             
  5983  18f0           JR 5975               

L06_5985:      ; vient de 06:5970
  5985  fe99           CP 99                 
  5987  2015           JR NZ,599E            
  5989  cd5902         CALL 0259             
  598C  cd563c         CALL 3C56             
  598F  c8             RET Z                 
  5990  cd5b5a         CALL 5A5B             
  5993  3ed6           LD A,D6               
  5995  cd002c         CALL 2C00             
  5998  cd823a         CALL 3A82             
  599B  c3b030         JP 30B0               

L06_599E:      ; vient de 06:5987
  599E  fe94           CP 94                 
  59A0  2040           JR NZ,59E2            
L06_59A2:      ; vient de 06:59AE
  59A2  cd823a         CALL 3A82             
  59A5  280c           JR Z,59B3             
  59A7  fed6           CP D6                 
  59A9  2805           JR Z,59B0             
  59AB  cd8e3a         CALL 3A8E             
  59AE  18f2           JR 59A2               

L06_59B0:      ; vient de 06:59A9
  59B0  cd062c         CALL 2C06             
L06_59B3:      ; vient de 06:59A5
  59B3  2110c0         LD HL,C010            ; adresse de _curCol
  59B6  35             DEC (HL)              
  59B7  3e3a           LD A,3A               
  59B9  cdb63f         CALL 3FB6             ; _putc
  59BC  dd2113c0       LD IX,C013            
  59C0  0600           LD B,00               
L06_59C2:      ; vient de 06:59D9
  59C2  cd8e2b         CALL 2B8E             
  59C5  2814           JR Z,59DB             
  59C7  4f             LD C,A                
  59C8  78             LD A,B                
  59C9  fe64           CP 64                 
  59CB  300e           JR NC,59DB            
  59CD  dd7100         LD (IX+0),C           
  59D0  dd23           INC IX                
  59D2  04             INC B                 
  59D3  cdaa30         CALL 30AA             
  59D6  79             LD A,C                
  59D7  fed6           CP D6                 
  59D9  20e7           JR NZ,59C2            
L06_59DB:      ; vient de 06:59C5, 06:59CB
  59DB  78             LD A,B                
  59DC  3212c0         LD (C012),A           
  59DF  c3b030         JP 30B0               

L06_59E2:      ; vient de 06:59A0
  59E2  feae           CP AE                 
  59E4  201d           JR NZ,5A03            
  59E6  3a12c0         LD A,(C012)           
  59E9  b7             OR A                  
  59EA  c8             RET Z                 
  59EB  47             LD B,A                
  59EC  dd2113c0       LD IX,C013            
L06_59F0:      ; vient de 06:59FE
  59F0  dd7e00         LD A,(IX+0)           
  59F3  dd23           INC IX                
  59F5  cd002c         CALL 2C00             
  59F8  2806           JR Z,5A00             
  59FA  79             LD A,C                
  59FB  cdb63f         CALL 3FB6             ; _putc
  59FE  10f0           DJNZ 59F0             
L06_5A00:      ; vient de 06:59F8
  5A00  c3b030         JP 30B0               

L06_5A03:      ; vient de 06:59E4
  5A03  fe17           CP 17                 
  5A05  cae05c         JP Z,5CE0             
  5A08  fe16           CP 16                 
  5A0A  cc7102         CALL Z,0271           
  5A0D  79             LD A,C                
  5A0E  b7             OR A                  
  5A0F  c8             RET Z                 
  5A10  cdc830         CALL 30C8             
  5A13  cd942b         CALL 2B94             
  5A16  fdcb0e7e       BIT 7,(IY+14)         
  5A1A  c8             RET Z                 
  5A1B  2a7fc3         LD HL,(C37F)          
  5A1E  ed5b5dd0       LD DE,(D05D)          
  5A22  b7             OR A                  
  5A23  ed52           SBC HL,DE             
  5A25  c8             RET Z                 
  5A26  e5             PUSH HL               
  5A27  af             XOR A                 
  5A28  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5A2B  3a7ec3         LD A,(C37E)           
  5A2E  2a7fc3         LD HL,(C37F)          
  5A31  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5A34  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5A37  3a5fd0         LD A,(D05F)           
  5A3A  2a60d0         LD HL,(D060)          
  5A3D  cdd718         CALL 18D7             ; _dec_ptr_ahl
  5A40  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  5A43  cd403d         CALL 3D40             ; _mm_lddr
  5A46  cdfc35         CALL 35FC             
  5A49  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5A4C  cd9a2b         CALL 2B9A             
  5A4F  c1             POP BC                
L06_5A50:      ; vient de 06:5A56
  5A50  cde82b         CALL 2BE8             
  5A53  0b             DEC BC                
  5A54  79             LD A,C                
  5A55  b0             OR B                  
  5A56  20f8           JR NZ,5A50            
  5A58  c3b030         JP 30B0               

L06_5A5B:      ; partie de l'écran éditeur de programmes (contexte 06:586Ch) ; vient de 06:5972, 06:5990, 06:5A67
  5A5B  cd823a         CALL 3A82             
  5A5E  280c           JR Z,5A6C             
  5A60  fed6           CP D6                 
  5A62  2805           JR Z,5A69             
  5A64  cd8e3a         CALL 3A8E             
  5A67  18f2           JR 5A5B               

L06_5A69:      ; vient de 06:5A62
  5A69  cd062c         CALL 2C06             
L06_5A6C:      ; vient de 06:5A5E
  5A6C  2110c0         LD HL,C010            ; adresse de _curCol
  5A6F  35             DEC (HL)              
  5A70  cd0d01         CALL 010D             
  5A73  c9             RET                   

L06_5A74:      ; sortie de l'éditeur de programmes : octet 00h en tête, tampon refermé, type remis à 12h
  5A74  fdcb0986       RES 0,(IY+9)          ; onflags
  5A78  cd5902         CALL 0259             
  5A7B  fdcb1e46       BIT 0,(IY+30)         
  5A7F  c0             RET NZ                
  5A80  fdcb0156       BIT 2,(IY+1)          
  5A84  c8             RET Z                 
  5A85  cda02b         CALL 2BA0             
  5A88  3a62d0         LD A,(D062)           
  5A8B  2a63d0         LD HL,(D063)          
  5A8E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5A91  cd9a2b         CALL 2B9A             
  5A94  cda62b         CALL 2BA6             
  5A97  cddc2b         CALL 2BDC             
  5A9A  97             SUB A                 
  5A9B  cd002c         CALL 2C00             
  5A9E  cd7a30         CALL 307A             
  5AA1  2a76d0         LD HL,(D076)          
  5AA4  cd2522         CALL 2225             ; _RAM_PAGE_7
  5AA7  3612           LD (HL),12            
  5AA9  c9             RET                   

L06_5AAA:      ; partie de l'écran éditeur de programmes (contexte 06:586Ch)
  5AAA  c3003b         JP 3B00               

L06_5AAD:      ; partie de l'écran éditeur de programmes (contexte 06:586Ch)
  5AAD  c3f43a         JP 3AF4               

L06_5AB0:      ; partie de l'écran éditeur de programmes (contexte 06:586Ch)
  5AB0  d2ca3a         JP NC,3ACA            
  5AB3  cd123b         CALL 3B12             
  5AB6  c3b030         JP 30B0               

L06_5AB9:      ; vient de 00:3B8A
  5AB9  2aa7c1         LD HL,(C1A7)          
  5ABC  11f95b         LD DE,5BF9            
  5ABF  b7             OR A                  
  5AC0  ed52           SBC HL,DE             
  5AC2  c9             RET                   

L06_5AC3:      ; ligne de saisie d'un nom (écran 5BE6h) ; vient de 00:2E9A
  5AC3  cdd45a         CALL 5AD4             
L06_5AC6:      ; vient de 06:5ACC
  5AC6  c35a2f         JP 2F5A               

L06_5AC9:      ; ligne de saisie d'un nom (écran 5BE6h) ; vient de 00:2EA0
  5AC9  cd605b         CALL 5B60             
  5ACC  18f8           JR 5AC6               

L06_5ACE:      ; ligne de saisie d'un nom (écran 5BE6h) ; vient de 00:2B64
  5ACE  cdd45a         CALL 5AD4             
  5AD1  c3462b         JP 2B46               

L06_5AD4:      ; vient de 06:5AC3, 06:5ACE
  5AD4  fdcb11fe       SET 7,(IY+17)         
  5AD8  114026         LD DE,2640            
  5ADB  1803           JR 5AE0               

L06_5ADD:      ; vient de 06:49CF, 06:544A, 06:5716, 06:60E9, 06:63EC
  5ADD  115b27         LD DE,275B            
L06_5AE0:      ; vient de 06:5ADB
  5AE0  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  5AE4  215401         LD HL,0154            
  5AE7  37             SCF                   
L06_5AE8:      ; installe le contexte 06:5BE6h : ligne de saisie d'un nom ; vient de 06:5737, 06:5CE7, 06:643C, 06:6BAE
  5AE8  22e0c1         LD (C1E0),HL          
  5AEB  e1             POP HL                
  5AEC  f5             PUSH AF               
  5AED  d5             PUSH DE               
  5AEE  cd0c5b         CALL 5B0C             
  5AF1  cd4c5b         CALL 5B4C             
  5AF4  21e65b         LD HL,5BE6            
  5AF7  cddc07         CALL 07DC             
  5AFA  cddc5b         CALL 5BDC             
  5AFD  e1             POP HL                
  5AFE  cdd03d         CALL 3DD0             ; _puts
  5B01  cdb63c         CALL 3CB6             
  5B04  cd5902         CALL 0259             
  5B07  f1             POP AF                
  5B08  dc7102         CALL C,0271           
L06_5B0B:
  5B0B  c9             RET                   

L06_5B0C:      ; vient de 06:5AEE
  5B0C  22dec1         LD (C1DE),HL          
  5B0F  21fdc1         LD HL,C1FD            
  5B12  34             INC (HL)              
  5B13  b7             OR A                  
  5B14  cdeb06         CALL 06EB             
  5B17  21fdc1         LD HL,C1FD            
  5B1A  35             DEC (HL)              
  5B1B  2a0fc0         LD HL,(C00F)          ; _curRow
  5B1E  22dac1         LD (C1DA),HL          
  5B21  3aeac3         LD A,(C3EA)           
  5B24  e610           AND 10                
  5B26  32dcc1         LD (C1DC),A           
  5B29  3af7c3         LD A,(C3F7)           
  5B2C  e670           AND 70                
  5B2E  32ddc1         LD (C1DD),A           
  5B31  21a7c1         LD HL,C1A7            
  5B34  11b5c1         LD DE,C1B5            
  5B37  010e00         LD BC,000E            
  5B3A  edb0           LDIR                  
  5B3C  3af2c3         LD A,(C3F2)           
  5B3F  12             LD (DE),A             
  5B40  2159d0         LD HL,D059            
  5B43  11e2c1         LD DE,C1E2            
L06_5B46:      ; vient de 06:5BAA, 06:5C94, 06:5CA0, 06:5CAD
  5B46  cd2411         CALL 1124             
  5B49  eda0           LDI                   
  5B4B  c9             RET                   

L06_5B4C:      ; vient de 00:2B6A, 06:5AF1, 06:5DD5, 06:73DF
  5B4C  af             XOR A                 
  5B4D  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5B50  cd322d         CALL 2D32             
  5B53  cd4f41         CALL 414F             
  5B56  2193c0         LD HL,C093            ; adresse de _OP1EXT
L06_5B59:      ; vient de 06:5DA6
  5B59  cd9a2b         CALL 2B9A             
  5B5C  cda62b         CALL 2BA6             
  5B5F  c9             RET                   

L06_5B60:      ; affiche « ERR » ; 10 références
  5B60  e1             POP HL                
  5B61  22dec1         LD (C1DE),HL          
  5B64  f5             PUSH AF               
  5B65  cd822b         CALL 2B82             
  5B68  f1             POP AF                
  5B69  2110c0         LD HL,C010            ; adresse de _curCol
  5B6C  46             LD B,(HL)             
  5B6D  c5             PUSH BC               
  5B6E  360e           LD (HL),0E            
  5B70  21ae25         LD HL,25AE            
  5B73  cdd03d         CALL 3DD0             ; _puts
  5B76  cd4c2b         CALL 2B4C             
  5B79  f1             POP AF                
  5B7A  3210c0         LD (C010),A           ; _curCol
  5B7D  c9             RET                   

L06_5B7E:      ; 6 références
  5B7E  f5             PUSH AF               
  5B7F  e5             PUSH HL               
  5B80  d5             PUSH DE               
  5B81  c5             PUSH BC               
  5B82  cddc5b         CALL 5BDC             
  5B85  cdb63c         CALL 3CB6             
  5B88  21eac3         LD HL,C3EA            
  5B8B  3adcc1         LD A,(C1DC)           
  5B8E  cba6           RES 4,(HL)            
  5B90  b6             OR (HL)               
  5B91  77             LD (HL),A             
  5B92  3af7c3         LD A,(C3F7)           
  5B95  e68f           AND 8F                
  5B97  21ddc1         LD HL,C1DD            
  5B9A  b6             OR (HL)               
  5B9B  32f7c3         LD (C3F7),A           
  5B9E  2adac1         LD HL,(C1DA)          
  5BA1  220fc0         LD (C00F),HL          ; _curRow
  5BA4  21e2c1         LD HL,C1E2            
  5BA7  1159d0         LD DE,D059            
  5BAA  cd465b         CALL 5B46             
  5BAD  21b5c1         LD HL,C1B5            
  5BB0  11a7c1         LD DE,C1A7            
  5BB3  010e00         LD BC,000E            
  5BB6  edb0           LDIR                  
  5BB8  7e             LD A,(HL)             
  5BB9  32f2c3         LD (C3F2),A           
  5BBC  2189c0         LD HL,C089            ; adresse de _OP1
  5BBF  060b           LD B,0B               
L06_5BC1:      ; vient de 06:5BC6
  5BC1  5e             LD E,(HL)             
  5BC2  23             INC HL                
  5BC3  56             LD D,(HL)             
  5BC4  23             INC HL                
  5BC5  d5             PUSH DE               
  5BC6  10f9           DJNZ 5BC1             
  5BC8  e5             PUSH HL               
  5BC9  37             SCF                   
  5BCA  cdeb06         CALL 06EB             
  5BCD  e1             POP HL                
  5BCE  060b           LD B,0B               
L06_5BD0:      ; vient de 06:5BD5
  5BD0  d1             POP DE                
  5BD1  2b             DEC HL                
  5BD2  72             LD (HL),D             
  5BD3  2b             DEC HL                
  5BD4  73             LD (HL),E             
  5BD5  10f9           DJNZ 5BD0             
  5BD7  c1             POP BC                
  5BD8  d1             POP DE                
  5BD9  e1             POP HL                
  5BDA  f1             POP AF                
  5BDB  c9             RET                   

L06_5BDC:      ; vient de 06:5AFA, 06:5B82
  5BDC  2a3ed1         LD HL,(D13E)          
  5BDF  2d             DEC L                 
  5BE0  2600           LD H,00               
  5BE2  220fc0         LD (C00F),HL          ; _curRow
  5BE5  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  5BE6  dw 5BF9h        ; L06_5BF9
  5BE8  dw 5BF3h        ; L06_5BF3
  5BEA  dw 5B0Bh        ; L06_5B0B
  5BEC  dw 5B0Bh        ; L06_5B0B
  5BEE  dw 5B0Bh        ; L06_5B0B
  5BF0  dw 5C54h        ; L06_5C54
  5BF2  db 0Ah

L06_5BF3:      ; partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h)
  5BF3  cd7e5b         CALL 5B7E             
  5BF6  c3ca06         JP 06CA               

L06_5BF9:      ; partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h)
  5BF9  2110c0         LD HL,C010            ; adresse de _curCol
  5BFC  46             LD B,(HL)             
  5BFD  c5             PUSH BC               
  5BFE  360e           LD (HL),0E            
  5C00  cdb63c         CALL 3CB6             
  5C03  c1             POP BC                
  5C04  70             LD (HL),B             
  5C05  fe06           CP 06                 
  5C07  2018           JR NZ,5C21            
  5C09  cd882b         CALL 2B88             
  5C0C  2a5dd0         LD HL,(D05D)          
  5C0F  97             SUB A                 
  5C10  77             LD (HL),A             
  5C11  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
  5C14  ed52           SBC HL,DE             
  5C16  2805           JR Z,5C1D             
  5C18  7d             LD A,L                
  5C19  328ac0         LD (C08A),A           ; _OP1EXPM
  5C1C  37             SCF                   
L06_5C1D:      ; vient de 06:5C16, 06:5C44
  5C1D  2adec1         LD HL,(C1DE)          
  5C20  e9             JP (HL)               

L06_5C21:      ; vient de 06:5C07
  5C21  fe08           CP 08                 
  5C23  c2265e         JP NZ,5E26            
  5C26  2a5ad0         LD HL,(D05A)          
  5C29  ed5b5dd0       LD DE,(D05D)          
  5C2D  cd0701         CALL 0107             
  5C30  2014           JR NZ,5C46            
  5C32  2a63d0         LD HL,(D063)          
  5C35  ed5b60d0       LD DE,(D060)          
  5C39  cd0701         CALL 0107             
  5C3C  200b           JR NZ,5C49            
  5C3E  3e06           LD A,06               
  5C40  3205c0         LD (C005),A           
  5C43  b7             OR A                  
  5C44  18d7           JR 5C1D               

L06_5C46:      ; vient de 06:5C30
  5C46  cdb630         CALL 30B6             
L06_5C49:      ; vient de 06:5C3C
  5C49  cdb63c         CALL 3CB6             
  5C4C  cdbc30         CALL 30BC             
  5C4F  fdcb05a6       RES 4,(IY+5)          ; textflags
  5C53  c9             RET                   

L06_5C54:      ; routine de contexte, rangée comme sixième routine en 06:5CB6
  5C54  3812           JR C,5C68             
  5C56  cd6f5c         CALL 5C6F             
L06_5C59:      ; vient de 00:2E34
  5C59  210fc0         LD HL,C00F            ; adresse de _curRow
  5C5C  35             DEC (HL)              
  5C5D  46             LD B,(HL)             
  5C5E  213dd1         LD HL,D13D            
  5C61  4e             LD C,(HL)             
  5C62  70             LD (HL),B             
  5C63  cdc43a         CALL 3AC4             
  5C66  71             LD (HL),C             
  5C67  c9             RET                   

L06_5C68:      ; vient de 06:5C54
  5C68  cd123b         CALL 3B12             
  5C6B  cdcf5c         CALL 5CCF             
  5C6E  37             SCF                   
L06_5C6F:      ; partie de l'écran ligne de saisie d'un nom (contexte 06:5BE6h) ; vient de 06:5C56
  5C6F  2a0fc0         LD HL,(C00F)          ; _curRow
  5C72  e5             PUSH HL               
  5C73  f5             PUSH AF               
  5C74  7d             LD A,L                
  5C75  2adac1         LD HL,(C1DA)          
  5C78  220fc0         LD (C00F),HL          ; _curRow
  5C7B  21fdc1         LD HL,C1FD            
  5C7E  34             INC (HL)              
  5C7F  323ed1         LD (D13E),A           
  5C82  2abfc1         LD HL,(C1BF)          
  5C85  22b1c1         LD (C1B1),HL          
  5C88  3ac1c1         LD A,(C1C1)           
  5C8B  32b3c1         LD (C1B3),A           
  5C8E  2159d0         LD HL,D059            
  5C91  119dc2         LD DE,C29D            
  5C94  cd465b         CALL 5B46             
  5C97  cd9a11         CALL 119A             ; _MOVFROP1
  5C9A  21e2c1         LD HL,C1E2            
  5C9D  1159d0         LD DE,D059            
  5CA0  cd465b         CALL 5B46             
  5CA3  f1             POP AF                
  5CA4  cdeb06         CALL 06EB             
  5CA7  219dc2         LD HL,C29D            
  5CAA  1159d0         LD DE,D059            
  5CAD  cd465b         CALL 5B46             
  5CB0  e7             RST 20                
  5CB1  db05           IN A,(05)             ; lecture port 5 : page en 4000h
  5CB3  32b3c1         LD (C1B3),A           
  5CB6  21545c         LD HL,5C54            
  5CB9  22b1c1         LD (C1B1),HL          
  5CBC  2a0fc0         LD HL,(C00F)          ; _curRow
  5CBF  22dac1         LD (C1DA),HL          
  5CC2  213ed1         LD HL,D13E            
  5CC5  34             INC (HL)              
  5CC6  21fdc1         LD HL,C1FD            
  5CC9  35             DEC (HL)              
  5CCA  e1             POP HL                
  5CCB  220fc0         LD (C00F),HL          ; _curRow
  5CCE  c9             RET                   

L06_5CCF:      ; vient de 00:2E2E, 06:5C6B
  5CCF  213dd1         LD HL,D13D            
  5CD2  4e             LD C,(HL)             
  5CD3  3a0fc0         LD A,(C00F)           ; _curRow
  5CD6  77             LD (HL),A             
  5CD7  cdd03a         CALL 3AD0             
  5CDA  71             LD (HL),C             
  5CDB  210fc0         LD HL,C00F            ; adresse de _curRow
  5CDE  34             INC (HL)              
  5CDF  c9             RET                   

L06_5CE0:      ; vient de 00:30C2, 06:4CC7, 06:5A05
  5CE0  119a26         LD DE,269A            
  5CE3  215401         LD HL,0154            
  5CE6  37             SCF                   
  5CE7  cde85a         CALL 5AE8             
  5CEA  300a           JR NC,5CF6            
L06_5CEC:      ; vient de 06:5CF4
  5CEC  cd105d         CALL 5D10             
  5CEF  3008           JR NC,5CF9            
  5CF1  cd605b         CALL 5B60             
  5CF4  38f6           JR C,5CEC             
L06_5CF6:      ; vient de 06:5CEA
  5CF6  c37e5b         JP 5B7E               

L06_5CF9:      ; vient de 06:5CEF
  5CF9  cd7e5b         CALL 5B7E             
  5CFC  cd1631         CALL 3116             
  5CFF  fdcb05e6       SET 4,(IY+5)          ; textflags
  5D03  fdcb0efe       SET 7,(IY+14)         
  5D07  fdcb05ee       SET 5,(IY+5)          ; textflags
  5D0B  fdcb05b6       RES 6,(IY+5)          ; textflags
  5D0F  c9             RET                   

L06_5D10:      ; vient de 06:5CEC
  5D10  d7             RST 10                
  5D11  304a           JR NC,5D5D            
  5D13  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  5D16  e5             PUSH HL               
  5D17  21265d         LD HL,5D26            
  5D1A  cd410f         CALL 0F41             
  5D1D  cd0c32         CALL 320C             
  5D20  cd670f         CALL 0F67             
  5D23  e1             POP HL                
  5D24  1813           JR 5D39               

L06_5D26:      ; reprise après une erreur, filet posé en 06:5D17
  5D26  e1             POP HL                
  5D27  228ac0         LD (C08A),HL          ; _OP1EXPM
  5D2A  cd522b         CALL 2B52             
  5D2D  47             LD B,A                
  5D2E  3e8e           LD A,8E               
  5D30  d8             RET C                 
  5D31  78             LD A,B                
  5D32  fe23           CP 23                 
  5D34  3809           JR C,5D3F             
  5D36  cd1232         CALL 3212             
L06_5D39:      ; vient de 06:5D24
  5D39  1189c0         LD DE,C089            ; adresse de _OP1
  5D3C  97             SUB A                 
  5D3D  47             LD B,A                
  5D3E  c9             RET                   

L06_5D3F:      ; vient de 06:5D34
  5D3F  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  5D42  7e             LD A,(HL)             
  5D43  f5             PUSH AF               
  5D44  70             LD (HL),B             
  5D45  cd1e32         CALL 321E             
  5D48  2008           JR NZ,5D52            
  5D4A  f1             POP AF                
  5D4B  328bc0         LD (C08B),A           ; _OP1EXPL
  5D4E  3e89           LD A,89               
  5D50  37             SCF                   
  5D51  c9             RET                   

L06_5D52:      ; vient de 06:5D48
  5D52  f1             POP AF                
  5D53  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5D56  cd2432         CALL 3224             
  5D59  eb             EX DE,HL              
  5D5A  47             LD B,A                
  5D5B  97             SUB A                 
  5D5C  c9             RET                   

L06_5D5D:      ; vient de 06:5D11
  5D5D  7e             LD A,(HL)             
  5D5E  e61f           AND 1F                
  5D60  fe12           CP 12                 
  5D62  200f           JR NZ,5D73            
  5D64  cd621b         CALL 1B62             
  5D67  3e91           LD A,91               
  5D69  280f           JR Z,5D7A             
  5D6B  3ab4c1         LD A,(C1B4)           
  5D6E  fe08           CP 08                 
  5D70  3e12           LD A,12               
  5D72  c8             RET Z                 
L06_5D73:      ; vient de 06:5D62
  5D73  fe14           CP 14                 
  5D75  c8             RET Z                 
  5D76  fe0d           CP 0D                 
  5D78  3f             CCF                   
  5D79  d0             RET NC                
L06_5D7A:      ; vient de 06:5D69
  5D7A  37             SCF                   
  5D7B  3e8a           LD A,8A               
  5D7D  c9             RET                   

L06_5D7E:      ; vient de 00:2B76, 06:5883
  5D7E  d7             RST 10                
  5D7F  eb             EX DE,HL              
  5D80  f5             PUSH AF               
  5D81  e61f           AND 1F                
  5D83  47             LD B,A                
  5D84  f1             POP AF                
  5D85  78             LD A,B                
  5D86  d0             RET NC                
  5D87  cdaa10         CALL 10AA             ; _OP1TOOP3
  5D8A  3a5cd0         LD A,(D05C)           
  5D8D  2a5dd0         LD HL,(D05D)          
  5D90  f5             PUSH AF               
  5D91  e5             PUSH HL               
  5D92  3a5fd0         LD A,(D05F)           
  5D95  2a60d0         LD HL,(D060)          
  5D98  f5             PUSH AF               
  5D99  e5             PUSH HL               
  5D9A  3a62d0         LD A,(D062)           
  5D9D  2a63d0         LD HL,(D063)          
  5DA0  f5             PUSH AF               
  5DA1  e5             PUSH HL               
  5DA2  af             XOR A                 
  5DA3  2196c0         LD HL,C096            ; adresse de _OP2EXPL
  5DA6  cd595b         CALL 5B59             
  5DA9  cd7430         CALL 3074             
  5DAC  e1             POP HL                
  5DAD  f1             POP AF                
  5DAE  cda62b         CALL 2BA6             
  5DB1  e1             POP HL                
  5DB2  f1             POP AF                
  5DB3  cd9a2b         CALL 2B9A             
  5DB6  e1             POP HL                
  5DB7  f1             POP AF                
  5DB8  cd4f41         CALL 414F             
  5DBB  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5DBE  cde910         CALL 10E9             ; _OP3TOOP1
  5DC1  d633           SUB 33                
  5DC3  d8             RET C                 
  5DC4  3c             INC A                 
  5DC5  fe09           CP 09                 
  5DC7  3007           JR NC,5DD0            
  5DC9  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  5DCC  be             CP (HL)               
  5DCD  3e15           LD A,15               
  5DCF  c8             RET Z                 
L06_5DD0:      ; vient de 06:5DC7
  5DD0  37             SCF                   
  5DD1  c9             RET                   

L06_5DD2:      ; commence la saisie d'un nom sur la deuxième ligne ; vient de 00:2CD2, 06:435F, 06:5868
  5DD2  cdfc52         CALL 52FC             
L06_5DD5:      ; vient de 00:2B70
  5DD5  cd4c5b         CALL 5B4C             
  5DD8  cd7102         CALL 0271             
  5DDB  215401         LD HL,0154            
  5DDE  22e0c1         LD (C1E0),HL          
  5DE1  fdcb11fe       SET 7,(IY+17)         
  5DE5  fdcb1ec6       SET 0,(IY+30)         
  5DE9  c9             RET                   

L06_5DEA:      ; à la touche ENTER, recopie le nom tapé en OP1 (C08Ah) ; vient de 00:2CE4, 06:438B, 06:587F, 06:6845
  5DEA  fe06           CP 06                 
  5DEC  2013           JR NZ,5E01            
  5DEE  cd882b         CALL 2B88             
  5DF1  2a5dd0         LD HL,(D05D)          
  5DF4  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
  5DF7  b7             OR A                  
  5DF8  ed52           SBC HL,DE             
  5DFA  c8             RET Z                 
  5DFB  7d             LD A,L                
  5DFC  328ac0         LD (C08A),A           ; _OP1EXPM
  5DFF  37             SCF                   
  5E00  c9             RET                   

L06_5E01:      ; vient de 06:5DEC
  5E01  fe08           CP 08                 
  5E03  2021           JR NZ,5E26            
  5E05  cd6e30         CALL 306E             
  5E08  200d           JR NZ,5E17            
  5E0A  111043         LD DE,4310            
  5E0D  2aa7c1         LD HL,(C1A7)          
  5E10  cd0701         CALL 0107             
  5E13  2002           JR NZ,5E17            
  5E15  37             SCF                   
  5E16  c9             RET                   

L06_5E17:      ; vient de 06:5E08, 06:5E13
  5E17  cdb630         CALL 30B6             
  5E1A  cdb63c         CALL 3CB6             
  5E1D  cdbc30         CALL 30BC             
  5E20  fdcb05a6       RES 4,(IY+5)          ; textflags
  5E24  b7             OR A                  
  5E25  c9             RET                   

L06_5E26:      ; vient de 06:5C23, 06:5E03
  5E26  fe02           CP 02                 
  5E28  2005           JR NZ,5E2F            
  5E2A  cde22b         CALL 2BE2             
  5E2D  b7             OR A                  
  5E2E  c9             RET                   

L06_5E2F:      ; vient de 06:5E28
  5E2F  fe01           CP 01                 
  5E31  2005           JR NZ,5E38            
  5E33  cde82b         CALL 2BE8             
  5E36  b7             OR A                  
  5E37  c9             RET                   

L06_5E38:      ; vient de 06:5E31
  5E38  fe87           CP 87                 
  5E3A  2804           JR Z,5E40             
  5E3C  fe03           CP 03                 
  5E3E  2005           JR NZ,5E45            
L06_5E40:      ; vient de 06:5E3A
  5E40  cd822b         CALL 2B82             
  5E43  b7             OR A                  
  5E44  c9             RET                   

L06_5E45:      ; vient de 06:5E3E
  5E45  fe88           CP 88                 
  5E47  2804           JR Z,5E4D             
  5E49  fe04           CP 04                 
  5E4B  2005           JR NZ,5E52            
L06_5E4D:      ; vient de 06:5E47
  5E4D  cd882b         CALL 2B88             
  5E50  b7             OR A                  
  5E51  c9             RET                   

L06_5E52:      ; vient de 06:5E4B
  5E52  fe0a           CP 0A                 
  5E54  2005           JR NZ,5E5B            
  5E56  cdee2b         CALL 2BEE             
  5E59  b7             OR A                  
  5E5A  c9             RET                   

L06_5E5B:      ; vient de 06:5E54
  5E5B  fe09           CP 09                 
  5E5D  200c           JR NZ,5E6B            
  5E5F  fdcb05a6       RES 4,(IY+5)          ; textflags
  5E63  cdaa30         CALL 30AA             
  5E66  cd5e2b         CALL 2B5E             
  5E69  b7             OR A                  
  5E6A  c9             RET                   

L06_5E6B:      ; vient de 06:5E5D
  5E6B  79             LD A,C                
  5E6C  b7             OR A                  
  5E6D  c8             RET Z                 
  5E6E  2ae0c1         LD HL,(C1E0)          
  5E71  24             INC H                 
  5E72  2805           JR Z,5E79             
  5E74  25             DEC H                 
  5E75  cdf024         CALL 24F0             
  5E78  c8             RET Z                 
L06_5E79:      ; vient de 06:5E72
  5E79  79             LD A,C                
  5E7A  cd942b         CALL 2B94             
  5E7D  b7             OR A                  
  5E7E  c9             RET                   

L06_5E7F:      ; installe le contexte 06:5ECDh : réglage de la fenêtre (WINDOW) ; vient de 00:3F0E
  5E7F  21cd5e         LD HL,5ECD            
  5E82  cdd907         CALL 07D9             
  5E85  219326         LD HL,2693            
  5E88  cd0c4b         CALL 4B0C             
  5E8B  21dd5e         LD HL,5EDD            
  5E8E  cd1300         CALL 0013             
  5E91  2021           JR NZ,5EB4            
  5E93  cdf300         CALL 00F3             
  5E96  201c           JR NZ,5EB4            
  5E98  21f55e         LD HL,5EF5            
  5E9B  cdf800         CALL 00F8             
  5E9E  2014           JR NZ,5EB4            
  5EA0  215b5f         LD HL,5F5B            
  5EA3  cdfd00         CALL 00FD             
  5EA6  200c           JR NZ,5EB4            
  5EA8  21135f         LD HL,5F13            
  5EAB  fdcb1a6e       BIT 5,(IY+26)         
  5EAF  2803           JR Z,5EB4             
  5EB1  21375f         LD HL,5F37            
L06_5EB4:      ; 6 références
  5EB4  2269d0         LD (D069),HL          
  5EB7  cd1300         CALL 0013             
  5EBA  2807           JR Z,5EC3             
  5EBC  3e68           LD A,68               
  5EBE  cd7a3c         CALL 3C7A             
  5EC1  1803           JR 5EC6               

L06_5EC3:      ; vient de 06:5EBA
  5EC3  cdf03b         CALL 3BF0             
L06_5EC6:      ; vient de 06:5EC1, 06:7CEC
  5EC6  cd1f4b         CALL 4B1F             
  5EC9  cda54b         CALL 4BA5             
  5ECC  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  5ECD  dw 2C1Eh        ; L00_2C1E
  5ECF  dw 2DC2h        ; L00_2DC2
  5ED1  dw 2C78h        ; L00_2C78
  5ED3  dw 2D0Eh        ; L00_2D0E
  5ED5  dw 2D14h        ; L00_2D14
  5ED7  dw 2C7Eh        ; L00_2C7E
  5ED9  db 0Ah

  5EDA  db FFh,00h,00h,04h,E6h,27h,05h,E1h,27h,02h,EBh,27h,06h,09h,28h,07h
  5EEA  db 04h,28h,03h,0Eh,28h,3Bh,B9h,28h,FFh,00h,00h,0Fh,28h,28h,10h,23h
  5EFA  db 28h,0Bh,2Dh,28h,04h,E6h,27h,05h,E1h,27h,02h,EBh,27h,06h,09h,28h
  5F0A  db 07h,04h,28h,03h,0Eh,28h,FFh,00h,00h,08h,76h,27h,09h,71h,27h,0Ah
  5F1A  db 8Fh,27h,0Eh,89h,27h,04h,E6h,27h,05h,E1h,27h,02h,EBh,27h,06h,09h
  5F2A  db 28h,07h,04h,28h,03h,0Eh

  5F30  db "( v%"

  5F34  db FFh,00h,00h,08h,76h,27h,09h,71h,27h,0Ah,8Fh,27h,0Eh,89h,27h,04h
  5F44  db E6h,27h,05h,E1h,27h,02h,EBh,27h,06h,09h,28h,07h,04h,28h,03h,0Eh
  5F54  db 28h,39h,B3h,28h,FFh,00h,00h,08h,76h,27h,09h,71h,27h,0Ah,8Fh,27h
  5F64  db 04h,E6h,27h,05h,E1h,27h,02h,EBh,27h,06h,09h,28h,07h,04h,28h,03h
  5F74  db 0Eh,28h,FFh

L06_5F77:      ; vient de 06:6108
  5F77  cd2c65         CALL 652C             
L06_5F7A:      ; installe le contexte 06:52EFh : saisie des systèmes SIMULT et des polynômes POLY ; vient de 00:3ED2, 06:52D3, 06:6401
  5F7A  cd2565         CALL 6525             
  5F7D  d7             RST 10                
  5F7E  d40520         CALL NC,2005          ; _delvar
  5F81  21ef52         LD HL,52EF            
  5F84  cdcb07         CALL 07CB             
  5F87  cdee3d         CALL 3DEE             ; _clrScrn
  5F8A  214f27         LD HL,274F            
  5F8D  cd0c4b         CALL 4B0C             
  5F90  214626         LD HL,2646            
L06_5F93:      ; vient de 06:52EC
  5F93  cdff52         CALL 52FF             
  5F96  c3ca4b         JP 4BCA               

; descripteur de contexte : 6 routines puis 1 octet
  5F99  dw 6026h        ; L06_6026
  5F9B  dw 2DC2h        ; L00_2DC2
  5F9D  dw 652Ch        ; L06_652C
  5F9F  dw 2D0Eh        ; L00_2D0E
  5FA1  dw 2D14h        ; L00_2D14
  5FA3  dw 65A9h        ; L06_65A9
  5FA5  db 0Ah

L06_5FA6:      ; vient de 06:5340, 06:5661, 06:5FE6, 06:6129
  5FA6  210000         LD HL,0000            
  5FA9  226bd0         LD (D06B),HL          
L06_5FAC:      ; vient de 06:634F, 06:6418
  5FAC  210101         LD HL,0101            
  5FAF  2265d0         LD (D065),HL          
  5FB2  c9             RET                   

L06_5FB3:      ; reprise après une erreur, filet posé en 06:5FDA ; installe le contexte 06:5F99h : coefficients d'un système SIMULT
  5FB3  cd2565         CALL 6525             
  5FB6  d7             RST 10                
  5FB7  d40520         CALL NC,2005          ; _delvar
  5FBA  c3b405         JP 05B4               

L06_5FBD:      ; crée la matrice des coefficients d'un système SIMULT (n lignes, n + 1 colonnes) et ouvre leur saisie ; vient de 06:532B
  5FBD  53             LD D,E                
  5FBE  1c             INC E                 
  5FBF  cd2565         CALL 6525             
  5FC2  eb             EX DE,HL              
  5FC3  e5             PUSH HL               
  5FC4  cd4a1f         CALL 1F4A             ; _CREATERMAT
  5FC7  e1             POP HL                
  5FC8  22c0c0         LD (C0C0),HL          ; _OP6
  5FCB  eb             EX DE,HL              
  5FCC  78             LD A,B                
  5FCD  cd3a37         CALL 373A             
  5FD0  cd2112         CALL 1221             ; _OP1SET0
  5FD3  fdcb0086       RES 0,(IY+0)          ; trigflags
  5FD7  cd1637         CALL 3716             
  5FDA  21b35f         LD HL,5FB3            
  5FDD  cd410f         CALL 0F41             
  5FE0  cd4022         CALL 2240             
  5FE3  cd670f         CALL 0F67             
  5FE6  cda65f         CALL 5FA6             
L06_5FE9:      ; vient de 06:6426
  5FE9  21995f         LD HL,5F99            
  5FEC  cddc07         CALL 07DC             
  5FEF  cd8061         CALL 6180             
  5FF2  cdee3d         CALL 3DEE             ; _clrScrn
  5FF5  3e52           LD A,52               
  5FF7  cdf63b         CALL 3BF6             
L06_5FFA:      ; vient de 06:612F
  5FFA  cd1b62         CALL 621B             
  5FFD  cdb63c         CALL 3CB6             
  6000  3e01           LD A,01               
  6002  323dd1         LD (D13D),A           
  6005  320fc0         LD (C00F),A           ; _curRow
L06_6008:      ; vient de 06:6067
  6008  cd6262         CALL 6262             
L06_600B:      ; vient de 06:605C
  600B  cdca4b         CALL 4BCA             
  600E  cd5265         CALL 6552             
  6011  2802           JR Z,6015             
  6013  3806           JR C,601B             
L06_6015:      ; vient de 06:6011
  6015  cd0e62         CALL 620E             
  6018  c3b44b         JP 4BB4               

L06_601B:      ; vient de 06:6013
  601B  c3bf4b         JP 4BBF               

L06_601E:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:603C, 06:604D
  601E  3ab0d1         LD A,(D1B0)           
  6021  2165d0         LD HL,D065            
  6024  be             CP (HL)               
  6025  c9             RET                   

L06_6026:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h)
  6026  f5             PUSH AF               
  6027  c5             PUSH BC               
  6028  fdcb0156       BIT 2,(IY+1)          
  602C  cc6260         CALL Z,6062           
  602F  c1             POP BC                
  6030  f1             POP AF                
  6031  fe06           CP 06                 
  6033  2804           JR Z,6039             
  6035  fe04           CP 04                 
  6037  2031           JR NZ,606A            
L06_6039:      ; vient de 06:6033
  6039  cdea61         CALL 61EA             
  603C  cd1e60         CALL 601E             
  603F  da5761         JP C,6157             
  6042  34             INC (HL)              
  6043  cde84c         CALL 4CE8             
  6046  3817           JR C,605F             
  6048  cdae61         CALL 61AE             
  604B  201a           JR NZ,6067            
  604D  cd1e60         CALL 601E             
  6050  d4b34e         CALL NC,4EB3          
  6053  cd8862         CALL 6288             
  6056  cd5265         CALL 6552             
  6059  d40262         CALL NC,6202          
L06_605C:      ; vient de 06:6065
  605C  c30b60         JP 600B               

L06_605F:      ; vient de 06:6046, 06:60D2
  605F  320fc0         LD (C00F),A           ; _curRow
L06_6062:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; 10 références
  6062  cdae61         CALL 61AE             
  6065  28f5           JR Z,605C             
L06_6067:      ; vient de 06:604B, 06:60AB
  6067  c30860         JP 6008               

L06_606A:      ; vient de 06:6037
  606A  fe03           CP 03                 
  606C  c2e260         JP NZ,60E2            
  606F  cd6e30         CALL 306E             
  6072  2009           JR NZ,607D            
  6074  cd5265         CALL 6552             
  6077  d0             RET NC                
  6078  cd402e         CALL 2E40             
  607B  1803           JR 6080               

L06_607D:      ; vient de 06:6072
  607D  cdf261         CALL 61F2             
L06_6080:      ; vient de 06:607B
  6080  3a65d0         LD A,(D065)           
  6083  fe02           CP 02                 
  6085  d2cb60         JP NC,60CB            
  6088  3a66d0         LD A,(D066)           
  608B  fe02           CP 02                 
  608D  38d3           JR C,6062             
  608F  3d             DEC A                 
  6090  3266d0         LD (D066),A           
  6093  3ab0d1         LD A,(D1B0)           
  6096  3c             INC A                 
  6097  3265d0         LD (D065),A           
  609A  213ed1         LD HL,D13E            
  609D  be             CP (HL)               
  609E  3805           JR C,60A5             
  60A0  3a3ed1         LD A,(D13E)           
  60A3  d601           SUB 01                
L06_60A5:      ; vient de 06:609E
  60A5  320fc0         LD (C00F),A           ; _curRow
  60A8  cdad60         CALL 60AD             
  60AB  18ba           JR 6067               

L06_60AD:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:60A8
  60AD  2a0fc0         LD HL,(C00F)          ; _curRow
  60B0  e5             PUSH HL               
  60B1  cd803c         CALL 3C80             
  60B4  cd1b62         CALL 621B             
  60B7  180a           JR 60C3               

L06_60B9:      ; vient de 06:6641, 06:6A30
  60B9  2a0fc0         LD HL,(C00F)          ; _curRow
  60BC  e5             PUSH HL               
  60BD  68             LD L,B                
  60BE  2600           LD H,00               
  60C0  220fc0         LD (C00F),HL          ; _curRow
L06_60C3:      ; vient de 06:60B7
  60C3  cdb63c         CALL 3CB6             
  60C6  e1             POP HL                
  60C7  220fc0         LD (C00F),HL          ; _curRow
  60CA  c9             RET                   

L06_60CB:      ; vient de 06:6085
  60CB  3d             DEC A                 
  60CC  3265d0         LD (D065),A           
  60CF  cdfc4c         CALL 4CFC             
  60D2  308b           JR NC,605F            
  60D4  3a65d0         LD A,(D065)           
  60D7  cda267         CALL 67A2             
  60DA  cd8862         CALL 6288             
  60DD  cd0262         CALL 6202             
L06_60E0:      ; vient de 06:60EF
  60E0  1880           JR 6062               

L06_60E2:      ; vient de 06:606C
  60E2  fe16           CP 16                 
  60E4  2020           JR NZ,6106            
  60E6  cdea61         CALL 61EA             
  60E9  cddd5a         CALL 5ADD             
L06_60EC:      ; vient de 06:60F4
  60EC  cd4a64         CALL 644A             
  60EF  30ef           JR NC,60E0            
  60F1  cd605b         CALL 5B60             
  60F4  18f6           JR 60EC               

L06_60F6:      ; vient de 06:645A
  60F6  218ad1         LD HL,D18A            
  60F9  cd9311         CALL 1193             
  60FC  df             RST 18                
  60FD  cddf10         CALL 10DF             ; _OP4TOOP1
  6100  cdbe3d         CALL 3DBE             
  6103  c3b564         JP 64B5               

L06_6106:      ; vient de 06:60E4
  6106  fec1           CP C1                 
  6108  ca775f         JP Z,5F77             
  610B  fea6           CP A6                 
  610D  cacc62         JP Z,62CC             
  6110  fea9           CP A9                 
  6112  281e           JR Z,6132             
  6114  fea5           CP A5                 
  6116  283c           JR Z,6154             
  6118  fe8c           CP 8C                 
  611A  c2674c         JP NZ,4C67            
  611D  cd402e         CALL 2E40             
  6120  cd2565         CALL 6525             
  6123  d7             RST 10                
  6124  cb47           BIT 0,A               
  6126  c4fa37         CALL NZ,37FA          
  6129  cda65f         CALL 5FA6             
L06_612C:      ; vient de 06:6152
  612C  cd803c         CALL 3C80             
  612F  c3fa5f         JP 5FFA               

L06_6132:      ; vient de 06:6112
  6132  cd6e30         CALL 306E             
  6135  2009           JR NZ,6140            
  6137  cd5265         CALL 6552             
  613A  d0             RET NC                
  613B  cd402e         CALL 2E40             
  613E  1803           JR 6143               

L06_6140:      ; vient de 06:6135
  6140  cdf261         CALL 61F2             
L06_6143:      ; vient de 06:613E
  6143  3a66d0         LD A,(D066)           
  6146  fe02           CP 02                 
  6148  da6260         JP C,6062             
  614B  3d             DEC A                 
L06_614C:      ; vient de 06:616B
  614C  67             LD H,A                
  614D  2e01           LD L,01               
  614F  2265d0         LD (D065),HL          
  6152  18d8           JR 612C               

L06_6154:      ; vient de 06:6116
  6154  cdea61         CALL 61EA             
L06_6157:      ; vient de 06:603F
  6157  3a66d0         LD A,(D066)           
  615A  21b0d1         LD HL,D1B0            
  615D  be             CP (HL)               
  615E  d26260         JP NC,6062            
  6161  216cd0         LD HL,D06C            
  6164  be             CP (HL)               
  6165  2806           JR Z,616D             
  6167  d26260         JP NC,6062            
L06_616A:      ; vient de 06:617E
  616A  3c             INC A                 
  616B  18df           JR 614C               

L06_616D:      ; vient de 06:6165
  616D  3ab0d1         LD A,(D1B0)           
  6170  2b             DEC HL                
  6171  be             CP (HL)               
  6172  d26260         JP NC,6062            
  6175  97             SUB A                 
  6176  77             LD (HL),A             
  6177  23             INC HL                
  6178  7e             LD A,(HL)             
  6179  3c             INC A                 
  617A  77             LD (HL),A             
  617B  3a66d0         LD A,(D066)           
  617E  18ea           JR 616A               

L06_6180:      ; vient de 06:5343, 06:5FEF, 06:7BD6
  6180  fdcb018e       RES 1,(IY+1)          
  6184  c9             RET                   

L06_6185:      ; vient de 06:54B6, 06:631D
  6185  fdcb01ce       SET 1,(IY+1)          
  6189  c9             RET                   

L06_618A:      ; vient de 06:6743, 06:675F
  618A  fdcb014e       BIT 1,(IY+1)          
  618E  c9             RET                   

L06_618F:      ; vient de 00:2BB2, 06:5518, 06:61C1
  618F  cd4a23         CALL 234A             
L06_6192:      ; vient de 06:7A5A
  6192  fdcb0186       RES 0,(IY+1)          
  6196  3a89c0         LD A,(C089)           ; _OP1
  6199  f5             PUSH AF               
  619A  df             RST 18                
  619B  cde910         CALL 10E9             ; _OP3TOOP1
  619E  f1             POP AF                
  619F  e601           AND 01                
  61A1  2809           JR Z,61AC             
  61A3  d7             RST 10                
  61A4  cb47           BIT 0,A               
  61A6  c0             RET NZ                
  61A7  fdcb01c6       SET 0,(IY+1)          
  61AB  c9             RET                   

L06_61AC:      ; vient de 06:61A1
  61AC  d7             RST 10                
  61AD  c9             RET                   

L06_61AE:      ; 7 références
  61AE  fdcb0146       BIT 0,(IY+1)          
  61B2  c8             RET Z                 
  61B3  fdcb0186       RES 0,(IY+1)          
  61B7  c9             RET                   

L06_61B8:      ; vient de 00:2B34, 06:61F8
  61B8  cd522e         CALL 2E52             
  61BB  fdcb056e       BIT 5,(IY+5)          ; textflags
  61BF  281e           JR Z,61DF             
  61C1  cd8f61         CALL 618F             
  61C4  2a65d0         LD HL,(D065)          
  61C7  1600           LD D,00               
  61C9  5c             LD E,H                
  61CA  42             LD B,D                
  61CB  4d             LD C,L                
  61CC  e61e           AND 1E                
  61CE  fe06           CP 06                 
  61D0  2005           JR NZ,61D7            
  61D2  cd8834         CALL 3488             
  61D5  1805           JR 61DC               

L06_61D7:      ; vient de 06:61D0
  61D7  4b             LD C,E                
  61D8  42             LD B,D                
  61D9  cd8e34         CALL 348E             
L06_61DC:      ; vient de 06:61D5
  61DC  cd881d         CALL 1D88             
L06_61DF:      ; vient de 06:61BF
  61DF  cd5265         CALL 6552             
  61E2  d0             RET NC                
  61E3  2a65d0         LD HL,(D065)          
  61E6  226bd0         LD (D06B),HL          
  61E9  c9             RET                   

L06_61EA:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:6039, 06:60E6, 06:6154, 06:62CC
  61EA  cd6e30         CALL 306E             
  61ED  2003           JR NZ,61F2            
  61EF  33             INC SP                
  61F0  33             INC SP                
  61F1  c9             RET                   

L06_61F2:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:607D, 06:6140, 06:61ED
  61F2  21b405         LD HL,05B4            
  61F5  cd410f         CALL 0F41             
  61F8  cdb861         CALL 61B8             
  61FB  cd0262         CALL 6202             
  61FE  cd670f         CALL 0F67             
  6201  c9             RET                   

L06_6202:      ; 7 références
  6202  cd2c2d         CALL 2D2C             
  6205  cd0e62         CALL 620E             
  6208  cd1679         CALL 7916             
  620B  c3da78         JP 78DA               

L06_620E:      ; vient de 06:5550, 06:6015, 06:6205
  620E  cd5423         CALL 2354             
  6211  d7             RST 10                
  6212  78             LD A,B                
  6213  ed4b65d0       LD BC,(D065)          
  6217  cdf236         CALL 36F2             
  621A  c9             RET                   

L06_621B:      ; vient de 06:5FFA, 06:60B4
  621B  210000         LD HL,0000            
  621E  220fc0         LD (C00F),HL          ; _curRow
  6221  3e61           LD A,61               
  6223  cdb63f         CALL 3FB6             ; _putc
  6226  cd5c62         CALL 625C             
  6229  214428         LD HL,2844            
  622C  cdd03d         CALL 3DD0             ; _puts
  622F  3ab0d1         LD A,(D1B0)           
  6232  fe03           CP 03                 
  6234  3807           JR C,623D             
  6236  3ece           LD A,CE               
  6238  cdb63f         CALL 3FB6             ; _putc
  623B  1805           JR 6242               

L06_623D:      ; vient de 06:6234
  623D  3e2b           LD A,2B               
  623F  cdb63f         CALL 3FB6             ; _putc
L06_6242:      ; vient de 06:623B
  6242  3e61           LD A,61               
  6244  cdb63f         CALL 3FB6             ; _putc
  6247  cd5c62         CALL 625C             
  624A  3e2c           LD A,2C               
  624C  cdc055         CALL 55C0             
  624F  3e78           LD A,78               
  6251  cdc055         CALL 55C0             
  6254  cd536d         CALL 6D53             
  6257  3e62           LD A,62               
  6259  cdb63f         CALL 3FB6             ; _putc
L06_625C:      ; vient de 06:6226, 06:6247, 06:629E
  625C  3a66d0         LD A,(D066)           
  625F  c3c655         JP 55C6               

L06_6262:      ; vient de 06:6008
  6262  cdbe65         CALL 65BE             
  6265  cdcc55         CALL 55CC             
  6268  180c           JR 6276               

L06_626A:      ; vient de 06:561B
  626A  cdbe65         CALL 65BE             
  626D  cd8862         CALL 6288             
  6270  cd5265         CALL 6552             
  6273  d40262         CALL NC,6202          
L06_6276:      ; vient de 06:6268
  6276  c3be65         JP 65BE               

L06_6279:      ; vient de 06:6359, 06:6764
  6279  3e01           LD A,01               
  627B  3210c0         LD (C010),A           ; _curCol
  627E  3e78           LD A,78               
  6280  cdb63f         CALL 3FB6             ; _putc
  6283  3a66d0         LD A,(D066)           
  6286  181f           JR 62A7               

L06_6288:      ; vient de 06:6053, 06:60DA, 06:626D, 06:6775
  6288  3a65d0         LD A,(D065)           
  628B  4f             LD C,A                
  628C  21b0d1         LD HL,D1B0            
  628F  be             CP (HL)               
  6290  2802           JR Z,6294             
  6292  3019           JR NC,62AD            
L06_6294:      ; vient de 06:6290
  6294  3e01           LD A,01               
  6296  3210c0         LD (C010),A           ; _curCol
  6299  3e61           LD A,61               
  629B  cdb63f         CALL 3FB6             ; _putc
  629E  cd5c62         CALL 625C             
  62A1  3e2c           LD A,2C               
  62A3  cdb63f         CALL 3FB6             ; _putc
L06_62A6:      ; vient de 06:62CA
  62A6  79             LD A,C                
L06_62A7:      ; vient de 06:6286, 06:62BA
  62A7  cdc655         CALL 55C6             
  62AA  c3536d         JP 6D53               

L06_62AD:      ; vient de 06:6292
  62AD  3e01           LD A,01               
  62AF  3210c0         LD (C010),A           ; _curCol
  62B2  3e62           LD A,62               
  62B4  cdb63f         CALL 3FB6             ; _putc
  62B7  3a66d0         LD A,(D066)           
  62BA  18eb           JR 62A7               

L06_62BC:      ; vient de 06:639D, 06:63D6
  62BC  3a66d0         LD A,(D066)           
  62BF  4f             LD C,A                
  62C0  3e01           LD A,01               
  62C2  3210c0         LD (C010),A           ; _curCol
  62C5  3e78           LD A,78               
  62C7  cdb63f         CALL 3FB6             ; _putc
  62CA  18da           JR 62A6               

L06_62CC:      ; vient de 06:610D
  62CC  cdea61         CALL 61EA             
  62CF  3a6cd0         LD A,(D06C)           
  62D2  21b0d1         LD HL,D1B0            
  62D5  be             CP (HL)               
  62D6  da6260         JP C,6062             
  62D9  3a6bd0         LD A,(D06B)           
  62DC  be             CP (HL)               
  62DD  da6260         JP C,6062             
  62E0  ca6260         JP Z,6062             
  62E3  cd8d4f         CALL 4F8D             
  62E6  210b64         LD HL,640B            
  62E9  22afc1         LD (C1AF),HL          
  62EC  fdcb0086       RES 0,(IY+0)          ; trigflags
  62F0  cd5423         CALL 2354             
  62F3  d7             RST 10                
  62F4  e61f           AND 1F                
  62F6  fe07           CP 07                 
  62F8  2004           JR NZ,62FE            
  62FA  fdcb00c6       SET 0,(IY+0)          ; trigflags
L06_62FE:      ; vient de 06:62F8
  62FE  97             SUB A                 
  62FF  327dd2         LD (D27D),A           
  6302  21b405         LD HL,05B4            
  6305  cd410f         CALL 0F41             
  6308  cdc038         CALL 38C0             
  630B  cd670f         CALL 0F67             
  630E  cd4f22         CALL 224F             
  6311  213865         LD HL,6538            
  6314  22abc1         LD (C1AB),HL          
  6317  218050         LD HL,5080            
  631A  22adc1         LD (C1AD),HL          
  631D  cd8561         CALL 6185             
  6320  cdee3d         CALL 3DEE             ; _clrScrn
  6323  3e53           LD A,53               
  6325  cdf63b         CALL 3BF6             
  6328  cd5423         CALL 2354             
  632B  d7             RST 10                
  632C  eb             EX DE,HL              
  632D  78             LD A,B                
  632E  cd943d         CALL 3D94             
  6331  ed536bd0       LD (D06B),DE          
  6335  cd4f63         CALL 634F             
  6338  21d267         LD HL,67D2            
  633B  22b1c1         LD (C1B1),HL          
  633E  217563         LD HL,6375            
  6341  22a7c1         LD (C1A7),HL          
  6344  cd0065         CALL 6500             
  6347  3e01           LD A,01               
  6349  3266d0         LD (D066),A           
  634C  c3a563         JP 63A5               

L06_634F:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:6335
  634F  cdac5f         CALL 5FAC             
  6352  97             SUB A                 
  6353  323dd1         LD (D13D),A           
L06_6356:      ; vient de 06:636F
  6356  320fc0         LD (C00F),A           ; _curRow
  6359  cd7962         CALL 6279             
  635C  cd5055         CALL 5550             
  635F  cdf054         CALL 54F0             
  6362  c8             RET Z                 
  6363  d8             RET C                 
  6364  34             INC (HL)              
  6365  3a0fc0         LD A,(C00F)           ; _curRow
  6368  3c             INC A                 
  6369  213ed1         LD HL,D13E            
  636C  be             CP (HL)               
  636D  2802           JR Z,6371             
  636F  18e5           JR 6356               

L06_6371:      ; vient de 06:636D
  6371  cdb34e         CALL 4EB3             
  6374  c9             RET                   

L06_6375:      ; routine de contexte, rangée comme première routine en 06:633E
  6375  fe06           CP 06                 
  6377  2804           JR Z,637D             
  6379  fe04           CP 04                 
  637B  203c           JR NZ,63B9            
L06_637D:      ; vient de 06:6377
  637D  cd1865         CALL 6518             
  6380  cd5055         CALL 5550             
  6383  cde854         CALL 54E8             
  6386  301d           JR NC,63A5            
  6388  3c             INC A                 
  6389  3266d0         LD (D066),A           
  638C  cde84c         CALL 4CE8             
  638F  3811           JR C,63A2             
  6391  3ab0d1         LD A,(D1B0)           
  6394  2166d0         LD HL,D066            
  6397  be             CP (HL)               
  6398  2803           JR Z,639D             
  639A  d4b34e         CALL NC,4EB3          
L06_639D:      ; vient de 06:6398
  639D  cdbc62         CALL 62BC             
  63A0  1803           JR 63A5               

L06_63A2:      ; vient de 06:638F
  63A2  320fc0         LD (C00F),A           ; _curRow
L06_63A5:      ; 6 références
  63A5  cd5055         CALL 5550             
  63A8  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  63AC  cd0465         CALL 6504             
  63AF  cd824e         CALL 4E82             
  63B2  cdbe3a         CALL 3ABE             
  63B5  cdb83a         CALL 3AB8             
  63B8  c9             RET                   

L06_63B9:      ; vient de 06:637B
  63B9  fe03           CP 03                 
  63BB  2024           JR NZ,63E1            
  63BD  cd1865         CALL 6518             
  63C0  cd5055         CALL 5550             
  63C3  3a66d0         LD A,(D066)           
  63C6  fe01           CP 01                 
  63C8  2814           JR Z,63DE             
  63CA  3d             DEC A                 
  63CB  3266d0         LD (D066),A           
  63CE  cdfc4c         CALL 4CFC             
  63D1  3008           JR NC,63DB            
  63D3  cd9f67         CALL 679F             
  63D6  cdbc62         CALL 62BC             
  63D9  1803           JR 63DE               

L06_63DB:      ; vient de 06:63D1
  63DB  320fc0         LD (C00F),A           ; _curRow
L06_63DE:      ; vient de 06:63C8, 06:63D9
  63DE  c3a563         JP 63A5               

L06_63E1:      ; vient de 06:63BB
  63E1  fe16           CP 16                 
  63E3  2015           JR NZ,63FA            
  63E5  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  63E9  cd5055         CALL 5550             
  63EC  cddd5a         CALL 5ADD             
L06_63EF:      ; vient de 06:63F8
  63EF  cd4a64         CALL 644A             
  63F2  d2a563         JP NC,63A5            
  63F5  cd605b         CALL 5B60             
  63F8  18f5           JR 63EF               

L06_63FA:      ; vient de 06:63E3
  63FA  fec1           CP C1                 
  63FC  2006           JR NZ,6404            
  63FE  cd3865         CALL 6538             
  6401  c37a5f         JP 5F7A               

L06_6404:      ; vient de 06:63FC
  6404  fe8e           CP 8E                 
  6406  2021           JR NZ,6429            
  6408  cddb21         CALL 21DB             
L06_640B:      ; routine de contexte, rangée comme cinquième routine en 06:62E6
  640B  cd881d         CALL 1D88             
  640E  3ab0d1         LD A,(D1B0)           
  6411  326cd0         LD (D06C),A           
  6414  3c             INC A                 
  6415  326bd0         LD (D06B),A           
  6418  cdac5f         CALL 5FAC             
  641B  fdcb05f6       SET 6,(IY+5)          ; textflags
  641F  cd5902         CALL 0259             
  6422  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  6426  c3e95f         JP 5FE9               

L06_6429:      ; vient de 06:6406
  6429  feaa           CP AA                 
  642B  2809           JR Z,6436             
  642D  feab           CP AB                 
  642F  2805           JR Z,6436             
  6431  feac           CP AC                 
  6433  c28c57         JP NZ,578C            
L06_6436:      ; vient de 06:642B, 06:642F
  6436  326bd0         LD (D06B),A           
  6439  cdf164         CALL 64F1             
  643C  cde85a         CALL 5AE8             
L06_643F:      ; vient de 06:6448
  643F  cd6f64         CALL 646F             
  6442  d2a563         JP NC,63A5            
  6445  cd605b         CALL 5B60             
  6448  18f5           JR 643F               

L06_644A:      ; vient de 06:49D2, 06:544D, 06:5719, 06:60EC, 06:63EF
  644A  301b           JR NC,6467            
  644C  216264         LD HL,6462            
  644F  cd410f         CALL 0F41             
  6452  cd7e10         CALL 107E             ; _OP1TOOP4
  6455  3e06           LD A,06               
  6457  cd4a7c         CALL 7C4A             
  645A  cdf660         CALL 60F6             
L06_645D:      ; vient de 06:6489, 06:6492, 06:6497
  645D  cd670f         CALL 0F67             
  6460  97             SUB A                 
  6461  c9             RET                   

L06_6462:      ; reprise après une erreur, filets posés en 06:6BC1, 06:644C, 06:57BC, 06:6471
  6462  cddf10         CALL 10DF             ; _OP4TOOP1
  6465  37             SCF                   
  6466  c9             RET                   

L06_6467:      ; vient de 06:644A, 06:646F, 06:64B5, 06:6BE3
  6467  cdd37a         CALL 7AD3             
  646A  cd7e5b         CALL 5B7E             
  646D  97             SUB A                 
  646E  c9             RET                   

L06_646F:      ; vient de 06:643F
  646F  30f6           JR NC,6467            
  6471  216264         LD HL,6462            
  6474  cd410f         CALL 0F41             
  6477  cd7e10         CALL 107E             ; _OP1TOOP4
  647A  3e06           LD A,06               
  647C  cd4a7c         CALL 7C4A             
  647F  3a6bd0         LD A,(D06B)           
  6482  feaa           CP AA                 
  6484  2005           JR NZ,648B            
  6486  cd9964         CALL 6499             
  6489  18d2           JR 645D               

L06_648B:      ; vient de 06:6484
  648B  feab           CP AB                 
  648D  2005           JR NZ,6494            
  648F  cdb764         CALL 64B7             
  6492  18c9           JR 645D               

L06_6494:      ; vient de 06:648D
  6494  cdde64         CALL 64DE             
  6497  18c4           JR 645D               

L06_6499:      ; vient de 06:6486
  6499  3ab0d1         LD A,(D1B0)           
  649C  67             LD H,A                
  649D  6f             LD L,A                
  649E  cd6265         CALL 6562             
  64A1  cd9065         CALL 6590             
  64A4  32c0c0         LD (C0C0),A           ; _OP6
  64A7  32c8c0         LD (C0C8),A           ; _OP6+8
L06_64AA:      ; vient de 06:64B0
  64AA  cde636         CALL 36E6             
  64AD  cd3437         CALL 3734             
  64B0  20f8           JR NZ,64AA            
L06_64B2:      ; vient de 06:64D4
  64B2  cddb21         CALL 21DB             
L06_64B5:      ; vient de 06:6103, 06:64EF
  64B5  18b0           JR 6467               

L06_64B7:      ; vient de 06:648F
  64B7  cd5c65         CALL 655C             
  64BA  cd9065         CALL 6590             
  64BD  32c9c0         LD (C0C9),A           ; _OP6+9
  64C0  3c             INC A                 
  64C1  32c0c0         LD (C0C0),A           ; _OP6
  64C4  3e01           LD A,01               
  64C6  32c8c0         LD (C0C8),A           ; _OP6+8
L06_64C9:      ; vient de 06:64DC
  64C9  cde636         CALL 36E6             
  64CC  cd7235         CALL 3572             
  64CF  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  64D2  d601           SUB 01                
  64D4  28dc           JR Z,64B2             
  64D6  32c1c0         LD (C0C1),A           ; _OP6EXPM
  64D9  32c9c0         LD (C0C9),A           ; _OP6+9
  64DC  18eb           JR 64C9               

L06_64DE:      ; vient de 06:6494
  64DE  cd4a23         CALL 234A             
  64E1  cd7a22         CALL 227A             
L06_64E4:      ; vient de 06:57E9
  64E4  cdbe3d         CALL 3DBE             
  64E7  2a86d2         LD HL,(D286)          
  64EA  cd2522         CALL 2225             ; _RAM_PAGE_7
  64ED  cbbe           RES 7,(HL)            
  64EF  18c4           JR 64B5               

L06_64F1:      ; vient de 06:6439
  64F1  cd5055         CALL 5550             
L06_64F4:      ; vient de 06:5734, 06:6BAB
  64F4  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  64F8  114026         LD DE,2640            
  64FB  215401         LD HL,0154            
  64FE  37             SCF                   
  64FF  c9             RET                   

L06_6500:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:6344
  6500  97             SUB A                 
  6501  320fc0         LD (C00F),A           ; _curRow
L06_6504:      ; vient de 06:56D0, 06:63AC
  6504  cd824e         CALL 4E82             
  6507  3a3fd1         LD A,(D13F)           
  650A  d601           SUB 01                
  650C  3210c0         LD (C010),A           ; _curCol
  650F  3e7f           LD A,7F               
  6511  cdb63f         CALL 3FB6             ; _putc
  6514  cd5a3e         CALL 3E5A             
  6517  c9             RET                   

L06_6518:      ; vient de 06:56A3, 06:56E1, 06:637D, 06:63BD
  6518  cd824e         CALL 4E82             
  651B  3a3fd1         LD A,(D13F)           
  651E  3d             DEC A                 
  651F  3210c0         LD (C010),A           ; _curCol
  6522  c3536d         JP 6D53               

L06_6525:      ; vient de 06:5F7A, 06:5FB3, 06:5FBF, 06:6120, 06:6541
  6525  210126         LD HL,2601            
  6528  228ac0         LD (C08A),HL          ; _OP1EXPM
  652B  c9             RET                   

L06_652C:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h) ; vient de 06:5F77
  652C  213865         LD HL,6538            
  652F  cd410f         CALL 0F41             
  6532  cd402e         CALL 2E40             
  6535  cd670f         CALL 0F67             
L06_6538:      ; routine de contexte, rangée comme troisième routine en 06:6311 ; reprise après une erreur, filet posé en 06:652C ; vient de 06:63FE
  6538  214b65         LD HL,654B            
  653B  cd410f         CALL 0F41             
  653E  cd881d         CALL 1D88             
  6541  cd2565         CALL 6525             
  6544  d7             RST 10                
  6545  d40520         CALL NC,2005          ; _delvar
  6548  cd670f         CALL 0F67             
L06_654B:      ; reprise après une erreur, filet posé en 06:6538
  654B  cd963e         CALL 3E96             
  654E  cd282b         CALL 2B28             
  6551  c9             RET                   

L06_6552:      ; 7 références
  6552  cdf054         CALL 54F0             
  6555  c0             RET NZ                
  6556  2b             DEC HL                
  6557  3a6bd0         LD A,(D06B)           
  655A  be             CP (HL)               
  655B  c9             RET                   

L06_655C:      ; vient de 06:64B7
  655C  3ab0d1         LD A,(D1B0)           
  655F  6f             LD L,A                
  6560  2601           LD H,01               
L06_6562:      ; vient de 06:649E
  6562  e5             PUSH HL               
  6563  d7             RST 10                
  6564  3806           JR C,656C             
  6566  cd6c38         CALL 386C             
  6569  cd0520         CALL 2005             ; _delvar
L06_656C:      ; vient de 06:6564
  656C  e1             POP HL                
  656D  3e01           LD A,01               
  656F  fdcb0046       BIT 0,(IY+0)          ; trigflags
  6573  280d           JR Z,6582             
  6575  bc             CP H                  
  6576  3005           JR NC,657D            
  6578  cd571f         CALL 1F57             ; _CREATECMAT
  657B  1810           JR 658D               

L06_657D:      ; vient de 06:6576
  657D  cd0b1f         CALL 1F0B             ; _CREATECVECT
  6580  180b           JR 658D               

L06_6582:      ; vient de 06:6573
  6582  bc             CP H                  
  6583  3005           JR NC,658A            
  6585  cd4a1f         CALL 1F4A             ; _CREATERMAT
  6588  1803           JR 658D               

L06_658A:      ; vient de 06:6583
  658A  cdde1e         CALL 1EDE             ; _CREATERVECT
L06_658D:      ; vient de 06:657B, 06:6580, 06:6588
  658D  c34022         JP 2240               

L06_6590:      ; vient de 06:64A1, 06:64BA
  6590  cd8723         CALL 2387             
  6593  d7             RST 10                
  6594  eb             EX DE,HL              
  6595  78             LD A,B                
  6596  cdfe36         CALL 36FE             
  6599  cd5423         CALL 2354             
  659C  d7             RST 10                
  659D  eb             EX DE,HL              
  659E  78             LD A,B                
  659F  cd3a37         CALL 373A             
  65A2  3ab0d1         LD A,(D1B0)           
  65A5  32c1c0         LD (C0C1),A           ; _OP6EXPM
  65A8  c9             RET                   

L06_65A9:      ; partie de l'écran coefficients d'un système SIMULT (contexte 06:5F99h)
  65A9  cdbe65         CALL 65BE             
  65AC  3a6cd0         LD A,(D06C)           
  65AF  32e0c9         LD (C9E0),A           
  65B2  cdc367         CALL 67C3             
  65B5  cdd565         CALL 65D5             
  65B8  3ae0c9         LD A,(C9E0)           
  65BB  326cd0         LD (D06C),A           
L06_65BE:      ; 8 références
  65BE  ed5b65d0       LD DE,(D065)          
  65C2  7b             LD A,E                
  65C3  5a             LD E,D                
  65C4  57             LD D,A                
  65C5  ed5365d0       LD (D065),DE          
  65C9  ed5b6bd0       LD DE,(D06B)          
  65CD  7b             LD A,E                
  65CE  5a             LD E,D                
  65CF  57             LD D,A                
  65D0  ed536bd0       LD (D06B),DE          
  65D4  c9             RET                   

L06_65D5:      ; vient de 00:2B40, 06:65B5, 06:67CB, 06:67D2, 06:67F2
  65D5  3866           JR C,663D             
  65D7  cdb03c         CALL 3CB0             
  65DA  fae265         JP M,65E2             
  65DD  cdac4e         CALL 4EAC             
  65E0  182d           JR 660F               

L06_65E2:      ; vient de 06:65DA
  65E2  3e07           LD A,07               
  65E4  90             SUB B                 
  65E5  47             LD B,A                
  65E6  3a6cd0         LD A,(D06C)           
  65E9  2166d0         LD HL,D066            
  65EC  96             SUB (HL)              
  65ED  d8             RET C                 
  65EE  210fc0         LD HL,C00F            ; adresse de _curRow
  65F1  86             ADD A,(HL)            
  65F2  380c           JR C,6600             
  65F4  b8             CP B                  
  65F5  d8             RET C                 
  65F6  2008           JR NZ,6600            
  65F8  3a0fc0         LD A,(C00F)           ; _curRow
  65FB  213dd1         LD HL,D13D            
  65FE  be             CP (HL)               
  65FF  d0             RET NC                
L06_6600:      ; vient de 06:65F2, 06:65F6
  6600  0e1f           LD C,1F               
  6602  78             LD A,B                
  6603  c5             PUSH BC               
  6604  cdc44e         CALL 4EC4             
  6607  c1             POP BC                
  6608  3ab4c1         LD A,(C1B4)           
  660B  fe0f           CP 0F                 
  660D  2814           JR Z,6623             
L06_660F:      ; vient de 06:65E0
  660F  3ab4c1         LD A,(C1B4)           
  6612  fe53           CP 53                 
  6614  c0             RET NZ                
  6615  213ed1         LD HL,D13E            
  6618  7e             LD A,(HL)             
  6619  f5             PUSH AF               
  661A  35             DEC (HL)              
  661B  cd1c47         CALL 471C             
  661E  f1             POP AF                
  661F  323ed1         LD (D13E),A           
  6622  c9             RET                   

L06_6623:      ; vient de 06:660D
  6623  3ab0d1         LD A,(D1B0)           
  6626  fe05           CP 05                 
  6628  c0             RET NZ                
  6629  0e07           LD C,07               
  662B  78             LD A,B                
  662C  fe04           CP 04                 
  662E  2009           JR NZ,6639            
  6630  3a0fc0         LD A,(C00F)           ; _curRow
  6633  2166d0         LD HL,D066            
  6636  be             CP (HL)               
  6637  c8             RET Z                 
  6638  78             LD A,B                
L06_6639:      ; vient de 06:662E
  6639  cdc44e         CALL 4EC4             
  663C  c9             RET                   

L06_663D:      ; vient de 06:65D5
  663D  3e07           LD A,07               
  663F  90             SUB B                 
  6640  47             LD B,A                
  6641  cdb960         CALL 60B9             
  6644  3a66d0         LD A,(D066)           
  6647  6f             LD L,A                
  6648  3a0fc0         LD A,(C00F)           ; _curRow
  664B  4f             LD C,A                
  664C  3a3dd1         LD A,(D13D)           
  664F  b9             CP C                  
  6650  3801           JR C,6653             
  6652  4f             LD C,A                
L06_6653:      ; vient de 06:6650, 06:665F
  6653  0c             INC C                 
  6654  2c             INC L                 
  6655  282c           JR Z,6683             
  6657  3a6cd0         LD A,(D06C)           
  665A  bd             CP L                  
  665B  3826           JR C,6683             
  665D  79             LD A,C                
  665E  b8             CP B                  
  665F  20f2           JR NZ,6653            
L06_6661:      ; vient de 06:6A4F
  6661  e5             PUSH HL               
  6662  dde1           POP IX                
  6664  2a3fd1         LD HL,(D13F)          
  6667  e5             PUSH HL               
  6668  2a0fc0         LD HL,(C00F)          ; _curRow
  666B  e5             PUSH HL               
  666C  3d             DEC A                 
  666D  320fc0         LD (C00F),A           ; _curRow
  6670  cdbf4e         CALL 4EBF             
  6673  210fc0         LD HL,C00F            ; adresse de _curRow
  6676  34             INC (HL)              
  6677  cdb566         CALL 66B5             
  667A  e1             POP HL                
L06_667B:      ; vient de 06:66B3
  667B  220fc0         LD (C00F),HL          ; _curRow
  667E  e1             POP HL                
  667F  223fd1         LD (D13F),HL          
  6682  c9             RET                   

L06_6683:      ; vient de 06:6655, 06:665B
  6683  3a3dd1         LD A,(D13D)           
  6686  3d             DEC A                 
  6687  47             LD B,A                
  6688  3a66d0         LD A,(D066)           
  668B  6f             LD L,A                
  668C  3a0fc0         LD A,(C00F)           ; _curRow
  668F  4f             LD C,A                
  6690  1e00           LD E,00               
L06_6692:      ; vient de 06:669A
  6692  0d             DEC C                 
  6693  2d             DEC L                 
  6694  c8             RET Z                 
  6695  e5             PUSH HL               
  6696  dde1           POP IX                
  6698  79             LD A,C                
  6699  b8             CP B                  
  669A  20f6           JR NZ,6692            
L06_669C:      ; vient de 06:6A6E
  669C  2a3fd1         LD HL,(D13F)          
  669F  e5             PUSH HL               
  66A0  2a0fc0         LD HL,(C00F)          ; _curRow
  66A3  e5             PUSH HL               
  66A4  3c             INC A                 
  66A5  320fc0         LD (C00F),A           ; _curRow
  66A8  cdbf4e         CALL 4EBF             
  66AB  cdd03a         CALL 3AD0             
  66AE  cdb566         CALL 66B5             
  66B1  e1             POP HL                
  66B2  2c             INC L                 
  66B3  18c6           JR 667B               

L06_66B5:      ; vient de 06:6677, 06:66AE
  66B5  3ab4c1         LD A,(C1B4)           
  66B8  fe10           CP 10                 
  66BA  ca716a         JP Z,6A71             
  66BD  2a66d0         LD HL,(D066)          
  66C0  e5             PUSH HL               
  66C1  dde5           PUSH IX               
  66C3  e1             POP HL                
  66C4  7d             LD A,L                
  66C5  3266d0         LD (D066),A           
  66C8  3ab4c1         LD A,(C1B4)           
  66CB  fe0f           CP 0F                 
  66CD  2816           JR Z,66E5             
  66CF  fe53           CP 53                 
  66D1  285f           JR Z,6732             
  66D3  fe02           CP 02                 
  66D5  286c           JR Z,6743             
  66D7  fe03           CP 03                 
  66D9  ca5f67         JP Z,675F             
  66DC  cd2e2b         CALL 2B2E             
  66DF  cd0262         CALL 6202             
  66E2  c38c67         JP 678C               

L06_66E5:      ; vient de 06:66CD
  66E5  cda867         CALL 67A8             
  66E8  97             SUB A                 
  66E9  3210c0         LD (C010),A           ; _curCol
  66EC  3a0fc0         LD A,(C00F)           ; _curRow
  66EF  fe05           CP 05                 
  66F1  382c           JR C,671F             
  66F3  3ab0d1         LD A,(D1B0)           
  66F6  fe05           CP 05                 
  66F8  2016           JR NZ,6710            
  66FA  2166d0         LD HL,D066            
  66FD  be             CP (HL)               
  66FE  2004           JR NZ,6704            
  6700  3e07           LD A,07               
  6702  1818           JR 671C               

L06_6704:      ; vient de 06:66FE
  6704  210fc0         LD HL,C00F            ; adresse de _curRow
  6707  35             DEC (HL)              
  6708  3ed0           LD A,D0               
  670A  cdb63f         CALL 3FB6             ; _putc
  670D  34             INC (HL)              
  670E  180f           JR 671F               

L06_6710:      ; vient de 06:66F8
  6710  fe06           CP 06                 
  6712  200b           JR NZ,671F            
  6714  2166d0         LD HL,D066            
  6717  be             CP (HL)               
  6718  2005           JR NZ,671F            
  671A  3ed0           LD A,D0               
L06_671C:      ; vient de 06:6702
  671C  cdb63f         CALL 3FB6             ; _putc
L06_671F:      ; vient de 06:66F1, 06:670E, 06:6712, 06:6718
  671F  cd6f4a         CALL 4A6F             
  6722  3a6bd0         LD A,(D06B)           
  6725  2166d0         LD HL,D066            
  6728  be             CP (HL)               
  6729  d4a848         CALL NC,48A8          
  672C  cd9767         CALL 6797             
  672F  c39267         JP 6792               

L06_6732:      ; vient de 06:66D1
  6732  cd9647         CALL 4796             
  6735  cdc545         CALL 45C5             
  6738  cd9767         CALL 6797             
  673B  cda867         CALL 67A8             
  673E  cd1c47         CALL 471C             
  6741  184f           JR 6792               

L06_6743:      ; vient de 06:66D5
  6743  cd8a61         CALL 618A             
  6746  2808           JR Z,6750             
  6748  cd4556         CALL 5645             
  674B  cd5555         CALL 5555             
  674E  183c           JR 678C               

L06_6750:      ; vient de 06:6746
  6750  cd2b56         CALL 562B             
  6753  2166d0         LD HL,D066            
  6756  3a6bd0         LD A,(D06B)           
  6759  be             CP (HL)               
  675A  d44455         CALL NC,5544          
  675D  182d           JR 678C               

L06_675F:      ; vient de 06:66D9
  675F  cd8a61         CALL 618A             
  6762  280e           JR Z,6772             
  6764  cd7962         CALL 6279             
  6767  cdbe65         CALL 65BE             
  676A  cd5055         CALL 5550             
  676D  cdbe65         CALL 65BE             
  6770  181a           JR 678C               

L06_6772:      ; vient de 06:6762
  6772  cdbe65         CALL 65BE             
  6775  cd8862         CALL 6288             
  6778  3ae0c9         LD A,(C9E0)           
  677B  326bd0         LD (D06B),A           
  677E  cd5265         CALL 6552             
  6781  3803           JR C,6786             
  6783  cd0262         CALL 6202             
L06_6786:      ; vient de 06:6781
  6786  cdbe65         CALL 65BE             
  6789  cdc367         CALL 67C3             
L06_678C:      ; vient de 06:66E2, 06:674E, 06:675D, 06:6770
  678C  cd9767         CALL 6797             
  678F  cda867         CALL 67A8             
L06_6792:      ; vient de 06:672F, 06:6741
  6792  e1             POP HL                
  6793  2266d0         LD (D066),HL          
  6796  c9             RET                   

L06_6797:      ; vient de 06:672C, 06:6738, 06:678C
  6797  3a0fc0         LD A,(C00F)           ; _curRow
  679A  213dd1         LD HL,D13D            
  679D  be             CP (HL)               
  679E  c0             RET NZ                
L06_679F:      ; vient de 06:63D3
  679F  3a66d0         LD A,(D066)           
L06_67A2:      ; vient de 06:60D7
  67A2  fe02           CP 02                 
  67A4  d4ac4e         CALL NC,4EAC          
  67A7  c9             RET                   

L06_67A8:      ; vient de 06:66E5, 06:673B, 06:678F
  67A8  3a0fc0         LD A,(C00F)           ; _curRow
  67AB  3c             INC A                 
  67AC  213ed1         LD HL,D13E            
  67AF  be             CP (HL)               
  67B0  c0             RET NZ                
  67B1  cde854         CALL 54E8             
  67B4  dcb34e         CALL C,4EB3           
  67B7  c9             RET                   

L06_67B8:      ; routine de contexte, rangée comme sixième routine en 06:5357 ; routine de contexte, rangée comme sixième routine en 06:5771
  67B8  3a6cd0         LD A,(D06C)           
  67BB  326bd0         LD (D06B),A           
  67BE  cdc367         CALL 67C3             
  67C1  182f           JR 67F2               

L06_67C3:      ; vient de 06:65B2, 06:6789, 06:67BE
  67C3  3ab0d1         LD A,(D1B0)           
  67C6  3c             INC A                 
  67C7  326cd0         LD (D06C),A           
  67CA  c9             RET                   

L06_67CB:      ; routine de contexte, rangée comme sixième routine en 06:54AA
  67CB  cdd565         CALL 65D5             
  67CE  cd5555         CALL 5555             
  67D1  c9             RET                   

L06_67D2:      ; routine de contexte, rangée comme sixième routine en 06:6338
  67D2  cdd565         CALL 65D5             
  67D5  c35055         JP 5550               

L06_67D8:      ; partie de l'écran écran INTERPOLATE (contexte 06:4850h)
  67D8  3a6cd0         LD A,(D06C)           
  67DB  326bd0         LD (D06B),A           
  67DE  3e06           LD A,06               
  67E0  326cd0         LD (D06C),A           
  67E3  180d           JR 67F2               

L06_67E5:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h)
  67E5  3a6cd0         LD A,(D06C)           
  67E8  326bd0         LD (D06B),A           
  67EB  f5             PUSH AF               
  67EC  c5             PUSH BC               
  67ED  cd1f45         CALL 451F             
  67F0  c1             POP BC                
  67F1  f1             POP AF                
L06_67F2:      ; vient de 06:67C1, 06:67E3
  67F2  cdd565         CALL 65D5             
  67F5  3a6bd0         LD A,(D06B)           
  67F8  326cd0         LD (D06C),A           
  67FB  c9             RET                   

L06_67FC:      ; vient de 06:6843
  67FC  cdac2b         CALL 2BAC             
L06_67FF:      ; installe le contexte 06:6817h : second éditeur de listes, choix du nom ; vient de 00:3F44, 06:69A4
  67FF  211768         LD HL,6817            
  6802  cdd107         CALL 07D1             
  6805  cdee3d         CALL 3DEE             ; _clrScrn
  6808  cd963e         CALL 3E96             
  680B  3e5a           LD A,5A               
  680D  cd7a3c         CALL 3C7A             
  6810  21fa25         LD HL,25FA            
  6813  cd0a2b         CALL 2B0A             
L06_6816:
  6816  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  6817  dw 683Ah        ; L06_683A
  6819  dw 2DC2h        ; L00_2DC2
  681B  dw 2BACh        ; L00_2BAC
  681D  dw 2D0Eh        ; L00_2D0E
  681F  dw 2CD8h        ; L00_2CD8
  6821  dw 6816h        ; L06_6816
  6823  db 0Ah

; descripteur de contexte : 6 routines puis 1 octet
  6824  dw 68A7h        ; L06_68A7
  6826  dw 2DC2h        ; L00_2DC2
  6828  dw 2B10h        ; L00_2B10
  682A  dw 2D0Eh        ; L00_2D0E
  682C  dw 2D14h        ; L00_2D14
  682E  dw 69FAh        ; L06_69FA
  6830  db 0Ah

L06_6831:      ; vient de 06:43AB, 06:684E
  6831  cd4f22         CALL 224F             
L06_6834:      ; vient de 06:748E
  6834  cd5902         CALL 0259             
  6837  c3c106         JP 06C1               

L06_683A:      ; installe le contexte 06:6824h : second éditeur de listes
  683A  fdcb1e46       BIT 0,(IY+30)         
  683E  ca7a53         JP Z,537A             
  6841  fec1           CP C1                 
  6843  28b7           JR Z,67FC             
  6845  cdea5d         CALL 5DEA             
  6848  d0             RET NC                
  6849  3e1e           LD A,1E               
  684B  cd3574         CALL 7435             
  684E  cd3168         CALL 6831             
  6851  cd963e         CALL 3E96             
  6854  3e58           LD A,58               
  6856  cd7a3c         CALL 3C7A             
  6859  cd803c         CALL 3C80             
  685C  3e10           LD A,10               
  685E  32b0d1         LD (D1B0),A           
  6861  21fa25         LD HL,25FA            
  6864  cd0c4b         CALL 4B0C             
  6867  3e3a           LD A,3A               
  6869  cdb63f         CALL 3FB6             ; _putc
  686C  cd5423         CALL 2354             
  686F  cdc875         CALL 75C8             
  6872  210100         LD HL,0001            
  6875  2269d0         LD (D069),HL          
  6878  7d             LD A,L                
L06_6879:      ; vient de 06:689F
  6879  320fc0         LD (C00F),A           ; _curRow
L06_687C:      ; vient de 06:68CE, 06:692C, 06:6954, 06:697A
  687C  cda769         CALL 69A7             
  687F  212468         LD HL,6824            
  6882  cddc07         CALL 07DC             
  6885  cdd379         CALL 79D3             
  6888  c9             RET                   

L06_6889:      ; vient de 06:68F9
  6889  cda47a         CALL 7AA4             
  688C  2269d0         LD (D069),HL          
  688F  3a3ed1         LD A,(D13E)           
  6892  5f             LD E,A                
  6893  1600           LD D,00               
  6895  cd0701         CALL 0107             
  6898  3003           JR NC,689D            
  689A  7d             LD A,L                
  689B  1802           JR 689F               

L06_689D:      ; vient de 06:6898
  689D  7b             LD A,E                
  689E  3d             DEC A                 
L06_689F:      ; vient de 06:689B
  689F  18d8           JR 6879               

L06_68A1:      ; vient de 00:3C86, 06:68FC, 06:77B1
  68A1  3e8c           LD A,8C               
  68A3  3203c0         LD (C003),A           
  68A6  c9             RET                   

L06_68A7:      ; partie de l'écran second éditeur de listes (contexte 06:6824h)
  68A7  fe06           CP 06                 
  68A9  2804           JR Z,68AF             
  68AB  fe04           CP 04                 
  68AD  202e           JR NZ,68DD            
L06_68AF:      ; vient de 06:68A9
  68AF  cd097a         CALL 7A09             
  68B2  2a69d0         LD HL,(D069)          
  68B5  23             INC HL                
  68B6  2269d0         LD (D069),HL          
  68B9  cde84c         CALL 4CE8             
  68BC  380a           JR C,68C8             
  68BE  cd997a         CALL 7A99             
  68C1  2808           JR Z,68CB             
  68C3  d4b34e         CALL NC,4EB3          
  68C6  1803           JR 68CB               

L06_68C8:      ; vient de 06:68BC
  68C8  320fc0         LD (C00F),A           ; _curRow
L06_68CB:      ; vient de 06:68C1, 06:68C6, 06:6924
  68CB  cdae61         CALL 61AE             
  68CE  20ac           JR NZ,687C            
  68D0  cdec75         CALL 75EC             
  68D3  cd997a         CALL 7A99             
  68D6  d4d478         CALL NC,78D4          
L06_68D9:      ; vient de 06:692F, 06:698B
  68D9  cdd379         CALL 79D3             
  68DC  c9             RET                   

L06_68DD:      ; vient de 06:68AD
  68DD  fe03           CP 03                 
  68DF  2050           JR NZ,6931            
  68E1  cd6e30         CALL 306E             
  68E4  200d           JR NZ,68F3            
  68E6  cd956a         CALL 6A95             
  68E9  d8             RET C                 
  68EA  cd997a         CALL 7A99             
  68ED  d0             RET NC                
  68EE  cd402e         CALL 2E40             
  68F1  1803           JR 68F6               

L06_68F3:      ; vient de 06:68E4
  68F3  cd097a         CALL 7A09             
L06_68F6:      ; vient de 06:68F1
  68F6  cd956a         CALL 6A95             
  68F9  da8968         JP C,6889             
  68FC  cca168         CALL Z,68A1           
  68FF  2b             DEC HL                
  6900  2269d0         LD (D069),HL          
  6903  cdfc4c         CALL 4CFC             
  6906  301e           JR NC,6926            
  6908  cda47a         CALL 7AA4             
  690B  ed5b69d0       LD DE,(D069)          
  690F  97             SUB A                 
  6910  ed52           SBC HL,DE             
  6912  bc             CP H                  
  6913  2009           JR NZ,691E            
  6915  7d             LD A,L                
  6916  3c             INC A                 
  6917  213ed1         LD HL,D13E            
  691A  be             CP (HL)               
  691B  dcb74e         CALL C,4EB7           
L06_691E:      ; vient de 06:6913
  691E  cd956a         CALL 6A95             
  6921  d4ac4e         CALL NC,4EAC          
  6924  18a5           JR 68CB               

L06_6926:      ; vient de 06:6906
  6926  320fc0         LD (C00F),A           ; _curRow
  6929  cdae61         CALL 61AE             
  692C  c27c68         JP NZ,687C            
  692F  18a8           JR 68D9               

L06_6931:      ; vient de 06:68DF
  6931  fe16           CP 16                 
  6933  c8             RET Z                 
  6934  fe96           CP 96                 
  6936  201f           JR NZ,6957            
  6938  cd997a         CALL 7A99             
  693B  da162b         JP C,2B16             
  693E  cd402e         CALL 2E40             
  6941  cdb74e         CALL 4EB7             
  6944  cd5423         CALL 2354             
  6947  cdec16         CALL 16EC             
  694A  ed4b69d0       LD BC,(D069)          
  694E  210100         LD HL,0001            
  6951  cd1c2b         CALL 2B1C             
  6954  c37c68         JP 687C               

L06_6957:      ; vient de 06:6936
  6957  fe9a           CP 9A                 
  6959  c27d69         JP NZ,697D            
  695C  cd097a         CALL 7A09             
  695F  21b405         LD HL,05B4            
  6962  cd410f         CALL 0F41             
  6965  cd5423         CALL 2354             
  6968  cdec16         CALL 16EC             
  696B  ed4b69d0       LD BC,(D069)          
  696F  0b             DEC BC                
  6970  210100         LD HL,0001            
  6973  b7             OR A                  
  6974  cd222b         CALL 2B22             
L06_6977:      ; vient de 06:699A
  6977  cd670f         CALL 0F67             
  697A  c37c68         JP 687C               

L06_697D:      ; vient de 06:6959
  697D  fe92           CP 92                 
  697F  c29c69         JP NZ,699C            
  6982  cd097a         CALL 7A09             
  6985  cd5423         CALL 2354             
  6988  d7             RST 10                
  6989  cb47           BIT 0,A               
  698B  cad968         JP Z,68D9             
  698E  cdf016         CALL 16F0             
  6991  21b405         LD HL,05B4            
  6994  cd410f         CALL 0F41             
  6997  cdfa37         CALL 37FA             
  699A  18db           JR 6977               

L06_699C:      ; vient de 06:697F
  699C  fec1           CP C1                 
  699E  c2674c         JP NZ,4C67            
  69A1  cd102b         CALL 2B10             
  69A4  c3ff67         JP 67FF               

L06_69A7:      ; vient de 06:687C
  69A7  3a0fc0         LD A,(C00F)           ; _curRow
  69AA  f5             PUSH AF               
  69AB  cd803c         CALL 3C80             
  69AE  f1             POP AF                
  69AF  f5             PUSH AF               
  69B0  2a69d0         LD HL,(D069)          
  69B3  e5             PUSH HL               
  69B4  3d             DEC A                 
  69B5  5f             LD E,A                
  69B6  1600           LD D,00               
  69B8  97             SUB A                 
  69B9  ed52           SBC HL,DE             
  69BB  2269d0         LD (D069),HL          
  69BE  3e01           LD A,01               
L06_69C0:      ; vient de 06:69EC
  69C0  320fc0         LD (C00F),A           ; _curRow
  69C3  cdec75         CALL 75EC             
  69C6  cd997a         CALL 7A99             
  69C9  d4d478         CALL NC,78D4          
  69CC  cd9f6a         CALL 6A9F             
  69CF  cd997a         CALL 7A99             
  69D2  381d           JR C,69F1             
  69D4  2009           JR NZ,69DF            
  69D6  e1             POP HL                
  69D7  e5             PUSH HL               
  69D8  cd0701         CALL 0107             
  69DB  3814           JR C,69F1             
  69DD  2812           JR Z,69F1             
L06_69DF:      ; vient de 06:69D4
  69DF  13             INC DE                
  69E0  ed5369d0       LD (D069),DE          
  69E4  3a0fc0         LD A,(C00F)           ; _curRow
  69E7  3c             INC A                 
  69E8  213ed1         LD HL,D13E            
  69EB  be             CP (HL)               
  69EC  38d2           JR C,69C0             
  69EE  cdb34e         CALL 4EB3             
L06_69F1:      ; vient de 06:69D2, 06:69DB, 06:69DD
  69F1  e1             POP HL                
  69F2  2269d0         LD (D069),HL          
  69F5  f1             POP AF                
  69F6  320fc0         LD (C00F),A           ; _curRow
  69F9  c9             RET                   

L06_69FA:      ; partie de l'écran second éditeur de listes (contexte 06:6824h)
  69FA  3830           JR C,6A2C             
  69FC  cdb03c         CALL 3CB0             
  69FF  fa066a         JP M,6A06             
  6A02  cdac4e         CALL 4EAC             
  6A05  c9             RET                   

L06_6A06:      ; vient de 06:69FF
  6A06  3e07           LD A,07               
  6A08  90             SUB B                 
  6A09  47             LD B,A                
  6A0A  3a0fc0         LD A,(C00F)           ; _curRow
  6A0D  4f             LD C,A                
  6A0E  2a69d0         LD HL,(D069)          
L06_6A11:      ; vient de 06:6A23
  6A11  78             LD A,B                
  6A12  b9             CP C                  
  6A13  3810           JR C,6A25             
  6A15  23             INC HL                
  6A16  c5             PUSH BC               
  6A17  e5             PUSH HL               
  6A18  cda47a         CALL 7AA4             
  6A1B  d1             POP DE                
  6A1C  c1             POP BC                
  6A1D  cd0701         CALL 0107             
  6A20  d8             RET C                 
  6A21  eb             EX DE,HL              
  6A22  0c             INC C                 
  6A23  18ec           JR 6A11               

L06_6A25:      ; vient de 06:6A13
  6A25  0e1f           LD C,1F               
  6A27  78             LD A,B                
  6A28  cdc44e         CALL 4EC4             
  6A2B  c9             RET                   

L06_6A2C:      ; vient de 06:69FA
  6A2C  3e07           LD A,07               
  6A2E  90             SUB B                 
  6A2F  47             LD B,A                
  6A30  cdb960         CALL 60B9             
  6A33  2a69d0         LD HL,(D069)          
  6A36  3a0fc0         LD A,(C00F)           ; _curRow
  6A39  4f             LD C,A                
L06_6A3A:      ; vient de 06:6A4D
  6A3A  0c             INC C                 
  6A3B  23             INC HL                
  6A3C  c5             PUSH BC               
  6A3D  e5             PUSH HL               
  6A3E  cda47a         CALL 7AA4             
  6A41  d1             POP DE                
  6A42  eb             EX DE,HL              
  6A43  c1             POP BC                
  6A44  cd0701         CALL 0107             
  6A47  2802           JR Z,6A4B             
  6A49  3007           JR NC,6A52            
L06_6A4B:      ; vient de 06:6A47
  6A4B  79             LD A,C                
  6A4C  b8             CP B                  
  6A4D  20eb           JR NZ,6A3A            
  6A4F  c36166         JP 6661               

L06_6A52:      ; vient de 06:6A49
  6A52  3a3dd1         LD A,(D13D)           
  6A55  3d             DEC A                 
  6A56  47             LD B,A                
  6A57  2a69d0         LD HL,(D069)          
  6A5A  3a0fc0         LD A,(C00F)           ; _curRow
  6A5D  4f             LD C,A                
  6A5E  110000         LD DE,0000            
L06_6A61:      ; vient de 06:6A6C
  6A61  0d             DEC C                 
  6A62  2b             DEC HL                
  6A63  cd0701         CALL 0107             
  6A66  c8             RET Z                 
  6A67  e5             PUSH HL               
  6A68  dde1           POP IX                
  6A6A  79             LD A,C                
  6A6B  b8             CP B                  
  6A6C  20f3           JR NZ,6A61            
  6A6E  c39c66         JP 669C               

L06_6A71:      ; vient de 06:66BA
  6A71  2a69d0         LD HL,(D069)          
  6A74  e5             PUSH HL               
  6A75  dd2269d0       LD (D069),IX          
  6A79  cdec75         CALL 75EC             
  6A7C  cda47a         CALL 7AA4             
  6A7F  dde5           PUSH IX               
  6A81  d1             POP DE                
  6A82  cd0701         CALL 0107             
  6A85  3809           JR C,6A90             
  6A87  cdd478         CALL 78D4             
  6A8A  cd9f6a         CALL 6A9F             
  6A8D  cdad6a         CALL 6AAD             
L06_6A90:      ; vient de 06:6A85
  6A90  e1             POP HL                
  6A91  2269d0         LD (D069),HL          
  6A94  c9             RET                   

L06_6A95:      ; vient de 06:68E6, 06:68F6, 06:691E, 06:6AA5
  6A95  110200         LD DE,0002            
  6A98  2a69d0         LD HL,(D069)          
  6A9B  cd0701         CALL 0107             
  6A9E  c9             RET                   

L06_6A9F:      ; vient de 06:69CC, 06:6A8A
  6A9F  3a0fc0         LD A,(C00F)           ; _curRow
  6AA2  fe01           CP 01                 
  6AA4  c0             RET NZ                
  6AA5  cd956a         CALL 6A95             
  6AA8  d8             RET C                 
  6AA9  cdac4e         CALL 4EAC             
  6AAC  c9             RET                   

L06_6AAD:      ; vient de 06:6A8D
  6AAD  3a0fc0         LD A,(C00F)           ; _curRow
  6AB0  3c             INC A                 
  6AB1  213ed1         LD HL,D13E            
  6AB4  be             CP (HL)               
  6AB5  c0             RET NZ                
  6AB6  cd997a         CALL 7A99             
  6AB9  d8             RET C                 
  6ABA  c8             RET Z                 
  6ABB  cdb34e         CALL 4EB3             
  6ABE  c9             RET                   

L06_6ABF:      ; vient de 06:6B22
  6ABF  cdac2b         CALL 2BAC             
L06_6AC2:      ; installe le contexte 06:6AE1h : calculs statistiques (menu CALC) ; vient de 00:3F56, 06:6B63
  6AC2  21e16a         LD HL,6AE1            
  6AC5  cdd107         CALL 07D1             
  6AC8  3e00           LD A,00               
  6ACA  323dd1         LD (D13D),A           
  6ACD  cdd36a         CALL 6AD3             
  6AD0  c39d73         JP 739D               

L06_6AD3:      ; partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) ; vient de 06:6ACD, 06:6B28
  6AD3  cdee3d         CALL 3DEE             ; _clrScrn
  6AD6  3e35           LD A,35               
  6AD8  cd7a3c         CALL 3C7A             
  6ADB  3e01           LD A,01               
  6ADD  32fec1         LD (C1FE),A           
L06_6AE0:      ; routine de contexte, rangée comme sixième routine en 06:6B3F
  6AE0  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  6AE1  dw 6AEEh        ; L06_6AEE
  6AE3  dw 2DC2h        ; L00_2DC2
  6AE5  dw 2BACh        ; L00_2BAC
  6AE7  dw 2D0Eh        ; L00_2D0E
  6AE9  dw 2CD8h        ; L00_2CD8
  6AEB  dw 6AE0h        ; L06_6AE0
  6AED  db 0Ah

L06_6AEE:      ; partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h)
  6AEE  fe03           CP 03                 
  6AF0  2809           JR Z,6AFB             
  6AF2  fe06           CP 06                 
  6AF4  2805           JR Z,6AFB             
  6AF6  fe04           CP 04                 
  6AF8  c2586b         JP NZ,6B58            
L06_6AFB:      ; vient de 06:6AF0, 06:6AF4
  6AFB  cd2d7c         CALL 7C2D             
  6AFE  c8             RET Z                 
  6AFF  3e04           LD A,04               
  6B01  cd057c         CALL 7C05             
  6B04  21b405         LD HL,05B4            
  6B07  cd410f         CALL 0F41             
  6B0A  d7             RST 10                
  6B0B  dac00e         JP C,0EC0             
  6B0E  e61f           AND 1F                
  6B10  cd6c38         CALL 386C             
  6B13  fe04           CP 04                 
  6B15  c2b00e         JP NZ,0EB0            
  6B18  cf             RST 08                
  6B19  cd147b         CALL 7B14             
  6B1C  cd1e11         CALL 111E             ; _OP2TOOP1
  6B1F  cd670f         CALL 0F67             
L06_6B22:      ; vient de 06:74BE
  6B22  cabf6a         JP Z,6ABF             
  6B25  cd427b         CALL 7B42             
  6B28  cdd36a         CALL 6AD3             
  6B2B  3e37           LD A,37               
  6B2D  cd7a3c         CALL 3C7A             
  6B30  cda075         CALL 75A0             
  6B33  21666b         LD HL,6B66            
  6B36  22a7c1         LD (C1A7),HL          
  6B39  21d67b         LD HL,7BD6            
  6B3C  22abc1         LD (C1AB),HL          
  6B3F  21e06a         LD HL,6AE0            
  6B42  22b1c1         LD (C1B1),HL          
  6B45  215d6b         LD HL,6B5D            
  6B48  22afc1         LD (C1AF),HL          
  6B4B  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
L06_6B4F:      ; vient de 06:555B, 06:6D7D
  6B4F  3af3c3         LD A,(C3F3)           
  6B52  e6c0           AND C0                
  6B54  32f3c3         LD (C3F3),A           
  6B57  c9             RET                   

L06_6B58:      ; vient de 06:6AF8
  6B58  fec1           CP C1                 
  6B5A  c2a276         JP NZ,76A2            
L06_6B5D:      ; routine de contexte, rangée comme cinquième routine en 06:6B45
  6B5D  cd402e         CALL 2E40             
L06_6B60:      ; vient de 06:6BEE
  6B60  cdda2a         CALL 2ADA             
  6B63  c3c26a         JP 6AC2               

L06_6B66:      ; routine de contexte, rangée comme première routine en 06:6B33 ; vient de 00:3F5C
  6B66  fe02           CP 02                 
  6B68  200e           JR NZ,6B78            
  6B6A  fdcb0e66       BIT 4,(IY+14)         
  6B6E  c8             RET Z                 
  6B6F  2a40d1         LD HL,(D140)          
  6B72  2b             DEC HL                
  6B73  2240d1         LD (D140),HL          
  6B76  1810           JR 6B88               

L06_6B78:      ; vient de 06:6B68
  6B78  fe01           CP 01                 
  6B7A  201a           JR NZ,6B96            
  6B7C  fdcb0e6e       BIT 5,(IY+14)         
  6B80  c8             RET Z                 
  6B81  2a40d1         LD HL,(D140)          
  6B84  23             INC HL                
  6B85  2240d1         LD (D140),HL          
L06_6B88:      ; vient de 06:6B76, 06:703F
  6B88  97             SUB A                 
  6B89  323fd1         LD (D13F),A           
  6B8C  cdb83a         CALL 3AB8             
  6B8F  cd8916         CALL 1689             
  6B92  cdec30         CALL 30EC             
  6B95  c9             RET                   

L06_6B96:      ; vient de 06:6B7A
  6B96  fead           CP AD                 
  6B98  204c           JR NZ,6BE6            
  6B9A  fdcb1d76       BIT 6,(IY+29)         
  6B9E  c8             RET Z                 
  6B9F  cd2817         CALL 1728             
  6BA2  c0             RET NZ                
  6BA3  cd9a3d         CALL 3D9A             
  6BA6  d7             RST 10                
  6BA7  d8             RET C                 
  6BA8  cd956c         CALL 6C95             
  6BAB  cdf464         CALL 64F4             
  6BAE  cde85a         CALL 5AE8             
L06_6BB1:      ; vient de 06:6BB9
  6BB1  cdbf6b         CALL 6BBF             
  6BB4  3005           JR NC,6BBB            
  6BB6  cd605b         CALL 5B60             
  6BB9  18f6           JR 6BB1               

L06_6BBB:      ; vient de 06:6BB4
  6BBB  cd956c         CALL 6C95             
  6BBE  c9             RET                   

L06_6BBF:      ; vient de 06:6BB1
  6BBF  301e           JR NC,6BDF            
  6BC1  216264         LD HL,6462            
  6BC4  cd410f         CALL 0F41             
  6BC7  cd7e10         CALL 107E             ; _OP1TOOP4
  6BCA  3e0a           LD A,0A               
  6BCC  cd4a7c         CALL 7C4A             
  6BCF  cf             RST 08                
  6BD0  cd9a3d         CALL 3D9A             
  6BD3  cd4f22         CALL 224F             
  6BD6  cd1e11         CALL 111E             ; _OP2TOOP1
  6BD9  cdbe3d         CALL 3DBE             
  6BDC  cd670f         CALL 0F67             
L06_6BDF:      ; vient de 06:6BBF
  6BDF  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  6BE3  c36764         JP 6467               

L06_6BE6:      ; vient de 06:6B98
  6BE6  fec1           CP C1                 
  6BE8  c0             RET NZ                
  6BE9  7b             LD A,E                
  6BEA  fe09           CP 09                 
  6BEC  d0             RET NC                
  6BED  b7             OR A                  
  6BEE  ca606b         JP Z,6B60             
  6BF1  3d             DEC A                 
  6BF2  2035           JR NZ,6C29            
  6BF4  fdcb1dee       SET 5,(IY+29)         
  6BF8  cd7823         CALL 2378             
  6BFB  cd4f22         CALL 224F             
  6BFE  cd7823         CALL 2378             
  6C01  3e02           LD A,02               
  6C03  0600           LD B,00               
  6C05  cde02a         CALL 2AE0             
  6C08  cdb26c         CALL 6CB2             
L06_6C0B:      ; vient de 06:6C26, 06:6D04
  6C0B  cd1d6d         CALL 6D1D             
  6C0E  cd536d         CALL 6D53             
  6C11  cd746d         CALL 6D74             
  6C14  3a69d0         LD A,(D069)           
  6C17  fe01           CP 01                 
  6C19  c8             RET Z                 
  6C1A  fe06           CP 06                 
  6C1C  2001           JR NZ,6C1F            
  6C1E  97             SUB A                 
L06_6C1F:      ; vient de 06:6C1C
  6C1F  3c             INC A                 
  6C20  3269d0         LD (D069),A           
  6C23  cd406d         CALL 6D40             
  6C26  c30b6c         JP 6C0B               

L06_6C29:      ; vient de 06:6BF2
  6C29  fdcb1dae       RES 5,(IY+29)         
  6C2D  3d             DEC A                 
  6C2E  3214c4         LD (C414),A           
  6C31  cd7823         CALL 2378             
  6C34  cd4f22         CALL 224F             
  6C37  cd7823         CALL 2378             
  6C3A  3a14c4         LD A,(C414)           
  6C3D  47             LD B,A                
  6C3E  3e02           LD A,02               
  6C40  cde02a         CALL 2AE0             
  6C43  cda26c         CALL 6CA2             
  6C46  3a14c4         LD A,(C414)           
  6C49  fe04           CP 04                 
  6C4B  3031           JR NC,6C7E            
L06_6C4D:      ; vient de 06:6CFF
  6C4D  3e07           LD A,07               
  6C4F  cd506d         CALL 6D50             
  6C52  3e14           LD A,14               
  6C54  cd716d         CALL 6D71             
  6C57  cd406d         CALL 6D40             
  6C5A  3e08           LD A,08               
  6C5C  cd506d         CALL 6D50             
  6C5F  3e15           LD A,15               
  6C61  cd716d         CALL 6D71             
  6C64  cd406d         CALL 6D40             
  6C67  3e09           LD A,09               
  6C69  cd506d         CALL 6D50             
  6C6C  3e10           LD A,10               
  6C6E  cd716d         CALL 6D71             
  6C71  cd406d         CALL 6D40             
  6C74  3e01           LD A,01               
  6C76  cd506d         CALL 6D50             
  6C79  3e00           LD A,00               
  6C7B  c3716d         JP 6D71               

L06_6C7E:      ; vient de 06:6C4B
  6C7E  cd366d         CALL 6D36             
  6C81  cd4a6d         CALL 6D4A             
  6C84  3e10           LD A,10               
  6C86  32b0d1         LD (D1B0),A           
L06_6C89:      ; vient de 06:6CA0
  6C89  cdab6c         CALL 6CAB             
  6C8C  cd8916         CALL 1689             
  6C8F  d7             RST 10                
  6C90  d8             RET C                 
  6C91  cdec30         CALL 30EC             
  6C94  c9             RET                   

L06_6C95:      ; vient de 06:6BA8, 06:6BBB
  6C95  3ab0d1         LD A,(D1B0)           
  6C98  fe10           CP 10                 
  6C9A  c0             RET NZ                
  6C9B  3e02           LD A,02               
  6C9D  320fc0         LD (C00F),A           ; _curRow
  6CA0  18e7           JR 6C89               

L06_6CA2:      ; vient de 06:6C43
  6CA2  cdb26c         CALL 6CB2             
L06_6CA5:      ; vient de 06:7296
  6CA5  3a14c4         LD A,(C414)           
  6CA8  cd0b6d         CALL 6D0B             
L06_6CAB:      ; vient de 06:6C89, 06:6CFA, 06:6D47, 06:73B6, 06:74B0
  6CAB  cdc36c         CALL 6CC3             
  6CAE  300e           JR NC,6CBE            
  6CB0  1809           JR 6CBB               

L06_6CB2:      ; vient de 06:6C08, 06:6CA2, 06:728D
  6CB2  cd803c         CALL 3C80             
  6CB5  3e02           LD A,02               
  6CB7  3269d0         LD (D069),A           
L06_6CBA:      ; vient de 06:73A5, 06:73C4
  6CBA  97             SUB A                 
L06_6CBB:      ; vient de 06:6CB0
  6CBB  320fc0         LD (C00F),A           ; _curRow
L06_6CBE:      ; vient de 06:6CAE, 06:6D44
  6CBE  97             SUB A                 
  6CBF  3210c0         LD (C010),A           ; _curCol
  6CC2  c9             RET                   

L06_6CC3:      ; affiche « PRegC » ; vient de 06:6CAB
  6CC3  3a0fc0         LD A,(C00F)           ; _curRow
  6CC6  3c             INC A                 
  6CC7  213ed1         LD HL,D13E            
  6CCA  be             CP (HL)               
  6CCB  d8             RET C                 
  6CCC  cdc43a         CALL 3AC4             
  6CCF  97             SUB A                 
  6CD0  c9             RET                   

  6CD1  db FDh,CBh,1Dh,76h,28h,32h,CDh,2Ah,3Eh,3Eh,02h,32h,69h,D0h,CDh,28h
  6CE1  db 17h,20h,20h,CDh,A5h,6Ch,3Ah,14h,C4h,FEh,04h,38h,11h,CDh,36h,6Dh
  6CF1  db CDh,4Eh,6Dh

  6CF4  217226         LD HL,2672            
  6CF7  cdd03d         CALL 3DD0             ; _puts
L06_6CFA:      ; vient de 06:6D02, 06:6D07 ; non atteint par le parcours
  6CFA  cdab6c         CALL 6CAB             
  6CFD  97             SUB A                 
  6CFE  c9             RET                   

  6CFF  cd4d6c         CALL 6C4D             
  6D02  18f6           JR 6CFA               

  6D04  cd0b6c         CALL 6C0B             
  6D07  18f1           JR 6CFA               

  6D09  db 37h,C9h

L06_6D0B:      ; vient de 06:6CA8
  6D0B  21346e         LD HL,6E34            
  6D0E  87             ADD A,A               
  6D0F  1600           LD D,00               
  6D11  5f             LD E,A                
  6D12  19             ADD HL,DE             
  6D13  cd3300         CALL 0033             
  6D16  cdd671         CALL 71D6             
  6D19  c9             RET                   

L06_6D1A:      ; vient de 06:6D50
  6D1A  3269d0         LD (D069),A           
L06_6D1D:      ; vient de 06:6C0B
  6D1D  21596d         LD HL,6D59            
  6D20  3e20           LD A,20               
  6D22  cdb63f         CALL 3FB6             ; _putc
  6D25  3a69d0         LD A,(D069)           
  6D28  d601           SUB 01                
  6D2A  87             ADD A,A               
  6D2B  1600           LD D,00               
  6D2D  5f             LD E,A                
  6D2E  19             ADD HL,DE             
  6D2F  cd3300         CALL 0033             
  6D32  cdd03d         CALL 3DD0             ; _puts
  6D35  c9             RET                   

L06_6D36:      ; vient de 06:6C7E
  6D36  3e01           LD A,01               
  6D38  cd506d         CALL 6D50             
  6D3B  3e00           LD A,00               
  6D3D  cd716d         CALL 6D71             
L06_6D40:      ; vient de 06:6C23, 06:6C57, 06:6C64, 06:6C71
  6D40  fdcb0556       BIT 2,(IY+5)          ; textScrolled (textflags)
  6D44  c2be6c         JP NZ,6CBE            
  6D47  c3ab6c         JP 6CAB               

L06_6D4A:      ; vient de 06:6C81
  6D4A  3e0a           LD A,0A               
  6D4C  1802           JR 6D50               

  6D4E  db 3Eh,0Bh

L06_6D50:      ; 7 références
  6D50  cd1a6d         CALL 6D1A             
L06_6D53:      ; `_putc` ; avec A = 3Dh ; 8 références
  6D53  3e3d           LD A,3D               
  6D55  cdb63f         CALL 3FB6             ; _putc
  6D58  c9             RET                   

  6D59  db 39h,26h,F0h

  6D5C  db "'3(6(k':("

  6D65  db 1Dh,25h,3Ah,25h,8Ah

  6D6A  db "&r&J%;&"

L06_6D71:      ; vient de 06:6C54, 06:6C61, 06:6C6E, 06:6C7B, 06:6D3D
  6D71  3269d0         LD (D069),A           
L06_6D74:      ; vient de 06:6C11
  6D74  3a69d0         LD A,(D069)           
  6D77  cde62a         CALL 2AE6             
  6D7A  cd2c2d         CALL 2D2C             
  6D7D  cd4f6b         CALL 6B4F             
  6D80  fdcb0596       RES 2,(IY+5)          ; textScrolled (textflags)
  6D84  3e15           LD A,15               
  6D86  213fd1         LD HL,D13F            
  6D89  96             SUB (HL)              
  6D8A  c36d55         JP 556D               

; Écran des résultats statistiques : listes de lignes (octet d'options, rangs, FDh équation, FEh PRegC, FFh fin)
  6D8D  db 01h,FDh,14h,15h,10h,00h,FFh,03h,FDh,00h,FEh,FFh,03h,FDh,00h,1Fh
  6D9D  db FEh,FFh,03h,FDh,FEh,FFh,01h,01h,02h,03h,04h,05h,00h,0Ah,0Bh,0Ch
  6DAD  db 0Dh,0Eh,0Fh,06h,07h,08h,09h,FFh,01h,01h,02h,03h,04h,05h,00h,06h
  6DBD  db 12h,11h,13h,07h,FFh

  6DC2  db "LinReg",0

  6DC9  db "ExpReg",0

  6DD0  db "LnReg",0

  6DD6  db "PwrReg",0

  6DDD  db "QuadraticReg",0

  6DEA  db "CubicReg",0

  6DF3  db "QuarticReg",0

  6DFE  db "Med-MedReg",0

  6E09  db "2-Var Stats",0

  6E15  db "1-Var Stats",0

  6E21  db "LogisticReg",0

  6E2D  db "SinReg",0

; Écran des résultats statistiques : titre de chaque modèle 00h à 0Ch
  6E34  dw 6DC2h,6DC9h,6DD0h,6DD6h,6DC2h,6DDDh,6DEAh,6DF3h
  6E44  dw 6DFEh,6E09h,6E15h,6E21h,6E2Dh

; Écran des résultats statistiques : début et fin de la liste de lignes de chaque modèle
  6E4E  dw 6D8Dh,6D93h,6D8Dh,6D93h,6D8Dh,6D93h,6D8Dh,6D93h
  6E5E  dw 6D8Dh,6D93h,6D94h,6D98h,6D94h,6D98h,6D94h,6D98h
  6E6E  dw 6D8Dh,6D93h,6DA3h,6DB4h,6DB5h,6DC1h,6D99h,6D9Eh
  6E7E  dw 6D9Fh,6DA2h

  6E82  db "y=ax+b",0

  6E89  db "y=a+bx",0

  6E90  db "y=a*b^x",0

  6E98  db "y=a*x^b",0

  6EA0  db "y=a+blnx",0

  6EA9  db "y=ax"

  6EAD  db 12h

  6EAE  db "+bx+c",0

  6EB4  db "y=ax"

  6EB8  db D5h,2Bh,62h,78h,12h

  6EBD  db "+cx+d",0

  6EC3  db "y=ax"

  6EC7  db EBh,2Bh,62h,78h,D5h,2Bh,63h,78h,12h

  6ED0  db "+dx+e",0

  6ED6  db "y=a*sin(bx+c)+d",0

  6EE6  db "y=a/(1+be^(cx))+d",0

; Écran des résultats statistiques : équation de chaque modèle (0 pour 09h et 0Ah)
  6EF8  dw 6E89h,6E90h,6EA0h,6E98h,6E82h,6EA9h,6EB4h,6EC3h
  6F08  dw 6E82h,0000h,0000h,6EE6h,6ED6h

  6F12  db 6Eh,00h,CBh,00h,C6h,78h,12h,00h,53h,78h,00h,C7h,78h,00h

  6F20  db "minX",0

  6F25  db "maxX",0

  6F2A  db "minY",0

  6F2F  db "maxY",0

  6F34  db CCh,00h,C6h,79h,00h,C6h,79h,12h,00h,53h,79h,00h,C7h,79h,00h,C6h
  6F44  db 78h,79h,00h,4Dh,65h,64h,00h

  6F4B  db "Qrtl1",0

  6F51  db "Qrtl3",0

  6F57  db 63h,00h,64h,00h,65h,00h,58h,31h,00h,58h,32h,00h,58h,33h,00h,59h
  6F67  db 31h,00h,59h,32h,00h,59h,33h,00h

  6F6F  db "tolMet",0

; Écran des résultats statistiques : nom de chaque rang de résultat 00h à 1Fh
  6F76  dw 6F12h,6F14h,2833h,6F16h,6F1Ah,6F1Dh,6F20h,6F25h
  6F86  dw 6F2Ah,6F2Fh,6F34h,6F36h,6F39h,6F3Dh,6F40h,6F43h
  6F96  dw 268Ah,6F47h,6F4Bh,6F51h,251Dh,253Ah,6F57h,6F59h
  6FA6  dw 6F5Bh,6F5Dh,6F60h,6F63h,6F66h,6F69h,6F6Ch,6F6Fh

L06_6FB6:      ; écran des résultats statistiques : titre (6E34h), lignes (6E4Eh), équation (6EF8h), noms des rangs (6F76h) ; modèle 0Ah pour OneVar ; vient de 00:3308
  6FB6  fdcb1d76       BIT 6,(IY+29)         
  6FBA  cac170         JP Z,70C1             
  6FBD  fdcb1de6       SET 4,(IY+29)         
  6FC1  210000         LD HL,0000            
  6FC4  220fc0         LD (C00F),HL          ; _curRow
  6FC7  cd2817         CALL 1728             
  6FCA  2804           JR Z,6FD0             
  6FCC  3e0a           LD A,0A               
  6FCE  1803           JR 6FD3               

L06_6FD0:      ; vient de 06:6FCA
  6FD0  3a14c4         LD A,(C414)           
L06_6FD3:      ; vient de 06:6FCE
  6FD3  87             ADD A,A               
  6FD4  87             ADD A,A               
  6FD5  5f             LD E,A                
  6FD6  1600           LD D,00               
  6FD8  214e6e         LD HL,6E4E            
  6FDB  19             ADD HL,DE             
  6FDC  e5             PUSH HL               
  6FDD  e5             PUSH HL               
  6FDE  cd3300         CALL 0033             
  6FE1  23             INC HL                
  6FE2  22bdd2         LD (D2BD),HL          
  6FE5  22c1d2         LD (D2C1),HL          
  6FE8  e1             POP HL                
  6FE9  23             INC HL                
  6FEA  23             INC HL                
  6FEB  cd3300         CALL 0033             
  6FEE  22bfd2         LD (D2BF),HL          
  6FF1  e1             POP HL                
  6FF2  cd3300         CALL 0033             
  6FF5  cb46           BIT 0,(HL)            
  6FF7  2811           JR Z,700A             
  6FF9  e5             PUSH HL               
  6FFA  21346e         LD HL,6E34            
  6FFD  cb3b           SRL E                 
  6FFF  19             ADD HL,DE             
  7000  cd3300         CALL 0033             
  7003  cde171         CALL 71E1             
  7006  cd803c         CALL 3C80             
  7009  e1             POP HL                
L06_700A:      ; vient de 06:6FF7
  700A  23             INC HL                
  700B  c31170         JP 7011               

L06_700E:      ; vient de 06:7173, 06:7197, 06:71B4
  700E  2ac1d2         LD HL,(D2C1)          
L06_7011:      ; vient de 06:700B, 06:70B5
  7011  e5             PUSH HL               
  7012  7e             LD A,(HL)             
  7013  feff           CP FF                 
  7015  cabe70         JP Z,70BE             
  7018  fefe           CP FE                 
  701A  2028           JR NZ,7044            
  701C  3a0fc0         LD A,(C00F)           ; _curRow
  701F  57             LD D,A                
  7020  3a3ed1         LD A,(D13E)           
  7023  3d             DEC A                 
  7024  3d             DEC A                 
  7025  ba             CP D                  
  7026  cabb70         JP Z,70BB             
  7029  3e20           LD A,20               
  702B  cdb63f         CALL 3FB6             ; _putc
  702E  217226         LD HL,2672            
  7031  cdd671         CALL 71D6             
  7034  3e3d           LD A,3D               
  7036  cdb63f         CALL 3FB6             ; _putc
  7039  cd9e3c         CALL 3C9E             ; _newline
  703C  cdec2a         CALL 2AEC             
  703F  cd886b         CALL 6B88             
  7042  186f           JR 70B3               

L06_7044:      ; vient de 06:701A
  7044  fefd           CP FD                 
  7046  2025           JR NZ,706D            
  7048  e5             PUSH HL               
  7049  cd2817         CALL 1728             
  704C  2804           JR Z,7052             
  704E  3e0a           LD A,0A               
  7050  1803           JR 7055               

L06_7052:      ; vient de 06:704C
  7052  3a14c4         LD A,(C414)           
L06_7055:      ; vient de 06:7050
  7055  f5             PUSH AF               
  7056  3e20           LD A,20               
  7058  cdb63f         CALL 3FB6             ; _putc
  705B  f1             POP AF                
  705C  87             ADD A,A               
  705D  5f             LD E,A                
  705E  1600           LD D,00               
  7060  21f86e         LD HL,6EF8            
  7063  19             ADD HL,DE             
  7064  cd3300         CALL 0033             
  7067  cdd671         CALL 71D6             
  706A  e1             POP HL                
  706B  1843           JR 70B0               

L06_706D:      ; vient de 06:7046
  706D  f5             PUSH AF               
  706E  e5             PUSH HL               
  706F  f5             PUSH AF               
  7070  3a0fc0         LD A,(C00F)           ; _curRow
  7073  57             LD D,A                
  7074  3a3ed1         LD A,(D13E)           
  7077  3d             DEC A                 
  7078  ba             CP D                  
  7079  283d           JR Z,70B8             
  707B  f1             POP AF                
  707C  87             ADD A,A               
  707D  5f             LD E,A                
  707E  1600           LD D,00               
  7080  21766f         LD HL,6F76            
  7083  19             ADD HL,DE             
  7084  cd3300         CALL 0033             
  7087  e5             PUSH HL               
  7088  3e20           LD A,20               
  708A  cdb63f         CALL 3FB6             ; _putc
  708D  cdc370         CALL 70C3             
  7090  e1             POP HL                
  7091  cdd671         CALL 71D6             
  7094  e1             POP HL                
  7095  3e3d           LD A,3D               
  7097  cdb63f         CALL 3FB6             ; _putc
  709A  f1             POP AF                
  709B  cde62a         CALL 2AE6             
  709E  3a89c0         LD A,(C089)           ; _OP1
  70A1  fe0b           CP 0B                 
  70A3  280b           JR Z,70B0             
  70A5  3e0a           LD A,0A               
  70A7  cdb82b         CALL 2BB8             
  70AA  219fc0         LD HL,C09F            ; adresse de _OP3
  70AD  cdd671         CALL 71D6             
L06_70B0:      ; vient de 06:706B, 06:70A3
  70B0  cd9e3c         CALL 3C9E             ; _newline
L06_70B3:      ; vient de 06:7042
  70B3  e1             POP HL                
  70B4  23             INC HL                
  70B5  c31170         JP 7011               

L06_70B8:      ; vient de 06:7079
  70B8  e1             POP HL                
  70B9  e1             POP HL                
  70BA  e1             POP HL                
L06_70BB:      ; vient de 06:7026
  70BB  cdd670         CALL 70D6             
L06_70BE:      ; vient de 06:7015
  70BE  e1             POP HL                
  70BF  b7             OR A                  
  70C0  c9             RET                   

L06_70C1:      ; vient de 06:6FBA
  70C1  37             SCF                   
  70C2  c9             RET                   

L06_70C3:      ; vient de 06:708D
  70C3  3a0fc0         LD A,(C00F)           ; _curRow
  70C6  fe01           CP 01                 
  70C8  c0             RET NZ                
  70C9  2ac1d2         LD HL,(D2C1)          
  70CC  ed5bbdd2       LD DE,(D2BD)          
  70D0  cd0701         CALL 0107             
  70D3  c8             RET Z                 
  70D4  184c           JR 7122               

L06_70D6:      ; écran des statistiques : flèche vers le bas (1Fh) en tête de la dernière ligne ; vient de 06:70BB, 06:716A, 06:71A8
  70D6  2a0fc0         LD HL,(C00F)          ; _curRow
  70D9  e5             PUSH HL               
  70DA  3a3ed1         LD A,(D13E)           
  70DD  3d             DEC A                 
  70DE  3d             DEC A                 
  70DF  4f             LD C,A                
  70E0  3a14c4         LD A,(C414)           
  70E3  fe0b           CP 0B                 
  70E5  2001           JR NZ,70E8            
  70E7  0d             DEC C                 
L06_70E8:      ; vient de 06:70E5
  70E8  79             LD A,C                
  70E9  6f             LD L,A                
  70EA  af             XOR A                 
  70EB  67             LD H,A                
  70EC  220fc0         LD (C00F),HL          ; _curRow
  70EF  3e1f           LD A,1F               
  70F1  cdb63f         CALL 3FB6             ; _putc
  70F4  e1             POP HL                
  70F5  220fc0         LD (C00F),HL          ; _curRow
  70F8  c9             RET                   

L06_70F9:      ; vient de 06:717C
  70F9  2a0fc0         LD HL,(C00F)          ; _curRow
  70FC  e5             PUSH HL               
  70FD  3a3ed1         LD A,(D13E)           
  7100  3d             DEC A                 
  7101  3d             DEC A                 
  7102  4f             LD C,A                
  7103  3a14c4         LD A,(C414)           
  7106  fe0b           CP 0B                 
  7108  2001           JR NZ,710B            
  710A  0d             DEC C                 
L06_710B:      ; vient de 06:7108
  710B  79             LD A,C                
  710C  6f             LD L,A                
  710D  af             XOR A                 
  710E  67             LD H,A                
  710F  220fc0         LD (C00F),HL          ; _curRow
  7112  cd503c         CALL 3C50             
  7115  7e             LD A,(HL)             
  7116  fe1f           CP 1F                 
  7118  3e20           LD A,20               
  711A  ccb63f         CALL Z,3FB6           ; _putc
  711D  e1             POP HL                
  711E  220fc0         LD (C00F),HL          ; _curRow
  7121  c9             RET                   

L06_7122:      ; écran des statistiques : flèche vers le haut (1Eh) en tête de la ligne 1 ; vient de 06:70D4, 06:718E
  7122  2a0fc0         LD HL,(C00F)          ; _curRow
  7125  e5             PUSH HL               
  7126  3e01           LD A,01               
  7128  6f             LD L,A                
  7129  af             XOR A                 
  712A  67             LD H,A                
  712B  220fc0         LD (C00F),HL          ; _curRow
  712E  3e1e           LD A,1E               
  7130  cdb63f         CALL 3FB6             ; _putc
  7133  e1             POP HL                
  7134  220fc0         LD (C00F),HL          ; _curRow
  7137  c9             RET                   

L06_7138:      ; vient de 06:715A
  7138  2a0fc0         LD HL,(C00F)          ; _curRow
  713B  e5             PUSH HL               
  713C  3e01           LD A,01               
  713E  6f             LD L,A                
  713F  af             XOR A                 
  7140  67             LD H,A                
  7141  220fc0         LD (C00F),HL          ; _curRow
  7144  3e20           LD A,20               
  7146  cdb63f         CALL 3FB6             ; _putc
  7149  e1             POP HL                
  714A  220fc0         LD (C00F),HL          ; _curRow
  714D  c9             RET                   

L06_714E:      ; écran des statistiques : une ligne vers le haut ; vient de 00:2AF2
  714E  2ac1d2         LD HL,(D2C1)          
  7151  ed5bbdd2       LD DE,(D2BD)          
  7155  cd0701         CALL 0107             
  7158  2005           JR NZ,715F            
  715A  cd3871         CALL 7138             
  715D  1817           JR 7176               

L06_715F:      ; vient de 06:7158
  715F  fdcb019e       RES 3,(IY+1)          
  7163  2b             DEC HL                
  7164  22c1d2         LD (D2C1),HL          
  7167  cd803c         CALL 3C80             
  716A  cdd670         CALL 70D6             
  716D  210100         LD HL,0001            
  7170  220fc0         LD (C00F),HL          ; _curRow
  7173  cd0e70         CALL 700E             
L06_7176:      ; vient de 06:715D
  7176  c9             RET                   

L06_7177:      ; écran des statistiques : une ligne vers le bas ; vient de 00:2AF8
  7177  cdb871         CALL 71B8             
  717A  3805           JR C,7181             
  717C  cdf970         CALL 70F9             
  717F  1819           JR 719A               

L06_7181:      ; vient de 06:717A
  7181  2ac1d2         LD HL,(D2C1)          
  7184  23             INC HL                
  7185  22c1d2         LD (D2C1),HL          
  7188  cd803c         CALL 3C80             
  718B  cd4072         CALL 7240             
  718E  dc2271         CALL C,7122           
  7191  210100         LD HL,0001            
  7194  220fc0         LD (C00F),HL          ; _curRow
  7197  cd0e70         CALL 700E             
L06_719A:      ; vient de 06:717F
  719A  c9             RET                   

L06_719B:      ; vient de 00:2AFE, 00:2B04
  719B  fdcb019e       RES 3,(IY+1)          
  719F  cd263c         CALL 3C26             
  71A2  cd803c         CALL 3C80             
  71A5  cd2672         CALL 7226             
  71A8  dcd670         CALL C,70D6           
  71AB  210100         LD HL,0001            
  71AE  220fc0         LD (C00F),HL          ; _curRow
  71B1  cd0672         CALL 7206             
  71B4  cd0e70         CALL 700E             
  71B7  c9             RET                   

L06_71B8:      ; vient de 06:7177
  71B8  3a14c4         LD A,(C414)           
  71BB  fe0b           CP 0B                 
  71BD  f5             PUSH AF               
  71BE  2a3dd1         LD HL,(D13D)          
  71C1  7c             LD A,H                
  71C2  95             SUB L                 
  71C3  3d             DEC A                 
  71C4  c1             POP BC                
  71C5  cb71           BIT 6,C               
  71C7  2801           JR Z,71CA             
  71C9  3d             DEC A                 
L06_71CA:      ; vient de 06:71C7
  71CA  2abfd2         LD HL,(D2BF)          
  71CD  ed5bc1d2       LD DE,(D2C1)          
  71D1  b7             OR A                  
  71D2  ed52           SBC HL,DE             
  71D4  bd             CP L                  
  71D5  c9             RET                   

L06_71D6:      ; 7 références
  71D6  7e             LD A,(HL)             
  71D7  b7             OR A                  
  71D8  2806           JR Z,71E0             
  71DA  cdb63f         CALL 3FB6             ; _putc
  71DD  23             INC HL                
  71DE  18f6           JR 71D6               

L06_71E0:      ; vient de 06:71D8
  71E0  c9             RET                   

L06_71E1:      ; vient de 06:7003
  71E1  3e01           LD A,01               
  71E3  323dd1         LD (D13D),A           
  71E6  110000         LD DE,0000            
  71E9  ed530fc0       LD (C00F),DE          ; _curRow
  71ED  cdd671         CALL 71D6             
  71F0  cdb63c         CALL 3CB6             
  71F3  c9             RET                   

  71F4  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  71F7  7e             LD A,(HL)             
  71F8  fe00           CP 00                 
  71FA  2809           JR Z,7205             
  71FC  47             LD B,A                
  71FD  23             INC HL                
L06_71FE:      ; vient de 06:7203 ; non atteint par le parcours
  71FE  7e             LD A,(HL)             
  71FF  cdb63f         CALL 3FB6             ; _putc
  7202  23             INC HL                
  7203  10f9           DJNZ 71FE             
L06_7205:      ; vient de 06:71FA ; non atteint par le parcours
  7205  c9             RET                   

L06_7206:      ; vient de 06:71B1
  7206  c5             PUSH BC               
  7207  d5             PUSH DE               
  7208  e5             PUSH HL               
  7209  4f             LD C,A                
  720A  2a3dd1         LD HL,(D13D)          
  720D  7c             LD A,H                
  720E  95             SUB L                 
  720F  3d             DEC A                 
  7210  ed5bc1d2       LD DE,(D2C1)          
  7214  2abdd2         LD HL,(D2BD)          
  7217  b7             OR A                  
  7218  ed52           SBC HL,DE             
  721A  2805           JR Z,7221             
  721C  eb             EX DE,HL              
  721D  2b             DEC HL                
  721E  22c1d2         LD (D2C1),HL          
L06_7221:      ; vient de 06:721A
  7221  4f             LD C,A                
  7222  e1             POP HL                
  7223  d1             POP DE                
  7224  c1             POP BC                
  7225  c9             RET                   

L06_7226:      ; vient de 06:71A5
  7226  c5             PUSH BC               
  7227  d5             PUSH DE               
  7228  e5             PUSH HL               
  7229  4f             LD C,A                
  722A  2a3dd1         LD HL,(D13D)          
  722D  7c             LD A,H                
  722E  95             SUB L                 
  722F  3d             DEC A                 
  7230  2abfd2         LD HL,(D2BF)          
  7233  ed5bc1d2       LD DE,(D2C1)          
  7237  b7             OR A                  
  7238  ed52           SBC HL,DE             
  723A  bd             CP L                  
  723B  4f             LD C,A                
  723C  e1             POP HL                
  723D  d1             POP DE                
  723E  c1             POP BC                
  723F  c9             RET                   

L06_7240:      ; vient de 06:718B
  7240  e5             PUSH HL               
  7241  d5             PUSH DE               
  7242  2ac1d2         LD HL,(D2C1)          
  7245  ed5bbdd2       LD DE,(D2BD)          
  7249  b7             OR A                  
  724A  ed52           SBC HL,DE             
  724C  2803           JR Z,7251             
  724E  37             SCF                   
  724F  1801           JR 7252               

L06_7251:      ; vient de 06:724C
  7251  b7             OR A                  
L06_7252:      ; vient de 06:724F
  7252  d1             POP DE                
  7253  e1             POP HL                
  7254  c9             RET                   

  7255  e5             PUSH HL               
  7256  d5             PUSH DE               
  7257  2ac1d2         LD HL,(D2C1)          
  725A  ed5bbdd2       LD DE,(D2BD)          
  725E  cd0701         CALL 0107             
  7261  d1             POP DE                
  7262  e1             POP HL                
  7263  c9             RET                   

L06_7264:      ; vient de 06:4889, 06:488D, 06:72BF
  7264  cd5f7b         CALL 7B5F             
L06_7267:      ; installe le contexte 06:72A4h : prévision statistique (FORECAST) ; vient de 00:3F62
  7267  fdcb1d76       BIT 6,(IY+29)         
  726B  280c           JR Z,7279             
  726D  cd2817         CALL 1728             
  7270  2007           JR NZ,7279            
  7272  3a14c4         LD A,(C414)           
  7275  fe09           CP 09                 
  7277  2005           JR NZ,727E            
L06_7279:      ; vient de 06:726B, 06:7270
  7279  3e17           LD A,17               
  727B  c3130f         JP 0F13               

L06_727E:      ; vient de 06:7277
  727E  21a472         LD HL,72A4            
  7281  cdd107         CALL 07D1             
  7284  211400         LD HL,0014            
  7287  cd2d22         CALL 222D             
  728A  cdee3d         CALL 3DEE             ; _clrScrn
  728D  cdb26c         CALL 6CB2             
  7290  21cb25         LD HL,25CB            
  7293  cdd03d         CALL 3DD0             ; _puts
  7296  cda56c         CALL 6CA5             
  7299  3e01           LD A,01               
  729B  323dd1         LD (D13D),A           
  729E  cd0848         CALL 4808             
  72A1  c3f047         JP 47F0               

; descripteur de contexte : 6 routines puis 1 octet
  72A4  dw 72B2h        ; L06_72B2
  72A6  dw 2DC2h        ; L00_2DC2
  72A8  dw 7B5Fh        ; L06_7B5F
  72AA  dw 2D0Eh        ; L00_2D0E
  72AC  dw 2D14h        ; L00_2D14
  72AE  dw 72B1h        ; L06_72B1
  72B0  db 0Ah

L06_72B1:      ; partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h)
  72B1  c9             RET                   

L06_72B2:      ; partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h)
  72B2  f5             PUSH AF               
  72B3  c5             PUSH BC               
  72B4  fdcb0156       BIT 2,(IY+1)          
  72B8  ccf047         CALL Z,47F0           
  72BB  c1             POP BC                
  72BC  f1             POP AF                
  72BD  fec1           CP C1                 
  72BF  ca6472         JP Z,7264             
  72C2  fe06           CP 06                 
  72C4  2804           JR Z,72CA             
  72C6  fe04           CP 04                 
  72C8  2034           JR NZ,72FE            
L06_72CA:      ; vient de 06:72C4, 06:7307
  72CA  cd6e30         CALL 306E             
  72CD  2010           JR NZ,72DF            
  72CF  3a66d0         LD A,(D066)           
  72D2  fe01           CP 01                 
  72D4  c0             RET NZ                
  72D5  3265d0         LD (D065),A           
  72D8  cd402e         CALL 2E40             
  72DB  3e01           LD A,01               
  72DD  1815           JR 72F4               

L06_72DF:      ; vient de 06:72CD
  72DF  cdb748         CALL 48B7             
  72E2  3a66d0         LD A,(D066)           
  72E5  2165d0         LD HL,D065            
  72E8  be             CP (HL)               
  72E9  2005           JR NZ,72F0            
  72EB  97             SUB A                 
  72EC  77             LD (HL),A             
  72ED  3a66d0         LD A,(D066)           
L06_72F0:      ; vient de 06:72E9
  72F0  fe02           CP 02                 
  72F2  3007           JR NC,72FB            
L06_72F4:      ; vient de 06:72DD
  72F4  3c             INC A                 
  72F5  3266d0         LD (D066),A           
  72F8  320fc0         LD (C00F),A           ; _curRow
L06_72FB:      ; vient de 06:72F2
  72FB  c3f047         JP 47F0               

L06_72FE:      ; vient de 06:72C8
  72FE  fe03           CP 03                 
  7300  200a           JR NZ,730C            
  7302  3a66d0         LD A,(D066)           
  7305  fe01           CP 01                 
  7307  28c1           JR Z,72CA             
  7309  c35a49         JP 495A               

L06_730C:      ; vient de 06:7300
  730C  fe16           CP 16                 
  730E  cac549         JP Z,49C5             
  7311  fea6           CP A6                 
  7313  c2e149         JP NZ,49E1            
  7316  3a0fc0         LD A,(C00F)           ; _curRow
  7319  fe01           CP 01                 
  731B  3003           JR NC,7320            
L06_731D:      ; vient de 06:7327, 06:7332, 06:734C, 06:7352
  731D  c3fd49         JP 49FD               

L06_7320:      ; vient de 06:731B
  7320  2026           JR NZ,7348            
  7322  3a6cd0         LD A,(D06C)           
  7325  fe02           CP 02                 
  7327  20f4           JR NZ,731D            
  7329  3a14c4         LD A,(C414)           
  732C  fe04           CP 04                 
  732E  3804           JR C,7334             
  7330  fe0b           CP 0B                 
  7332  38e9           JR C,731D             
L06_7334:      ; vient de 06:732E
  7334  21b405         LD HL,05B4            
  7337  cd410f         CALL 0F41             
  733A  cd8473         CALL 7384             
  733D  cd7823         CALL 2378             
  7340  cd1238         CALL 3812             
  7343  cd1216         CALL 1612             
  7346  1823           JR 736B               

L06_7348:      ; vient de 06:7320
  7348  3a6cd0         LD A,(D06C)           
  734B  a7             AND A                 
  734C  28cf           JR Z,731D             
  734E  3a65d0         LD A,(D065)           
  7351  a7             AND A                 
  7352  20c9           JR NZ,731D            
  7354  21b405         LD HL,05B4            
  7357  cd410f         CALL 0F41             
  735A  cd8473         CALL 7384             
  735D  cd5423         CALL 2354             
  7360  cd1838         CALL 3818             
  7363  cd1216         CALL 1612             
  7366  3e02           LD A,02               
  7368  326cd0         LD (D06C),A           
L06_736B:      ; vient de 06:7346
  736B  21142d         LD HL,2D14            
  736E  22afc1         LD (C1AF),HL          
  7371  97             SUB A                 
  7372  3265d0         LD (D065),A           
  7375  cd6c48         CALL 486C             
  7378  97             SUB A                 
  7379  3210c0         LD (C010),A           ; _curCol
  737C  3ed0           LD A,D0               
  737E  cdb63f         CALL 3FB6             ; _putc
  7381  c3574a         JP 4A57               

L06_7384:      ; partie de l'écran prévision statistique (FORECAST) (contexte 06:72A4h) ; vient de 06:733A, 06:735A
  7384  cd402e         CALL 2E40             
  7387  cdc44a         CALL 4AC4             
  738A  21604a         LD HL,4A60            
  738D  22afc1         LD (C1AF),HL          
  7390  c9             RET                   

L06_7391:      ; vient de 06:74C4, 06:769F ; non atteint par le parcours
  7391  cdaa7b         CALL 7BAA             
L06_7394:      ; installe le contexte 06:7420h : éditeur des listes de statistiques, dans du code que rien n'atteint (menus `36h` et `38h`) ; vient de 06:7896 ; non atteint par le parcours
  7394  212074         LD HL,7420            
  7397  cdd107         CALL 07D1             
  739A  cd8075         CALL 7580             
L06_739D:      ; vient de 06:6AD0
  739D  3e36           LD A,36               
  739F  cd7a3c         CALL 3C7A             
L06_73A2:      ; vient de 06:73AE, 06:73BC
  73A2  cda005         CALL 05A0             
  73A5  cdba6c         CALL 6CBA             
  73A8  32b0d1         LD (D1B0),A           
  73AB  cde37a         CALL 7AE3             
  73AE  38f2           JR C,73A2             
  73B0  21db27         LD HL,27DB            
  73B3  cdd675         CALL 75D6             
  73B6  cdab6c         CALL 6CAB             
  73B9  cddb7a         CALL 7ADB             
  73BC  38e4           JR C,73A2             
  73BE  21fe27         LD HL,27FE            
  73C1  cdd675         CALL 75D6             
L06_73C4:      ; vient de 06:74A3
  73C4  cdba6c         CALL 6CBA             
  73C7  3ab0d1         LD A,(D1B0)           
  73CA  cb87           RES 0,A               
  73CC  32b0d1         LD (D1B0),A           
L06_73CF:      ; vient de 06:74B3
  73CF  cd7102         CALL 0271             
  73D2  cd257b         CALL 7B25             
  73D5  2805           JR Z,73DC             
  73D7  cd5423         CALL 2354             
  73DA  1803           JR 73DF               

L06_73DC:      ; vient de 06:73D5
  73DC  cd7823         CALL 2378             
L06_73DF:      ; vient de 06:73DA
  73DF  cd4c5b         CALL 5B4C             
L06_73E2:      ; vient de 00:2AC8
  73E2  fdcb0cc6       SET 0,(IY+12)         ; curflags
  73E6  215cd0         LD HL,D05C            
  73E9  117ec3         LD DE,C37E            
  73EC  cd3411         CALL 1134             ; _MOV3B
  73EF  3aefc3         LD A,(C3EF)           
  73F2  32f0c3         LD (C3F0),A           
  73F5  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  73F8  5e             LD E,(HL)             
  73F9  23             INC HL                
  73FA  44             LD B,H                
  73FB  4d             LD C,L                
  73FC  1600           LD D,00               
  73FE  19             ADD HL,DE             
  73FF  3600           LD (HL),00            
  7401  cdbc2a         CALL 2ABC             
  7404  fdcb0c86       RES 0,(IY+12)         ; curflags
  7408  217ec3         LD HL,C37E            
  740B  115cd0         LD DE,D05C            
  740E  cd3411         CALL 1134             ; _MOV3B
  7411  cddc2b         CALL 2BDC             
  7414  cd824e         CALL 4E82             
  7417  fdcb05f6       SET 6,(IY+5)          ; textflags
  741B  fdcb11fe       SET 7,(IY+17)         
  741F  c9             RET                   

; descripteur de contexte : 6 routines puis 1 octet
  7420  dw 744Fh        ; 06:744F
  7422  dw 2DC2h        ; L00_2DC2
  7424  dw 7BAAh        ; L06_7BAA
  7426  dw 2D0Eh        ; L00_2D0E
  7428  dw 7C1Ah        ; L06_7C1A
  742A  dw 742Dh        ; L06_742D
  742C  db 0Ah

L06_742D:      ; partie de l'écran éditeur des listes de statistiques, dans du code que rien n'atteint (menus `36h` et `38h`) (contexte 06:7420h)
  742D  c9             RET                   

L06_742E:      ; vient de 06:74D0, 06:74D6 ; non atteint par le parcours
  742E  d7             RST 10                
  742F  3815           JR C,7446             
  7431  061f           LD B,1F               
  7433  180a           JR 743F               

L06_7435:      ; partie de l'écran second éditeur de listes, choix du nom (contexte 06:6817h) ; vient de 06:684B
  7435  f5             PUSH AF               
  7436  cd037c         CALL 7C03             
  7439  c1             POP BC                
  743A  380a           JR C,7446             
  743C  cd6c38         CALL 386C             
L06_743F:      ; vient de 06:7433
  743F  a0             AND B                 
  7440  fe04           CP 04                 
  7442  c8             RET Z                 
  7443  cd0520         CALL 2005             ; _delvar
L06_7446:      ; vient de 06:742F, 06:743A
  7446  210000         LD HL,0000            
  7449  cd181f         CALL 1F18             ; _CREATERLIST
  744C  c3df10         JP 10DF               ; _OP4TOOP1

  744F  db FDh,CBh,1Dh,7Eh,28h,17h,FEh,BEh,CAh,6Eh,05h,FEh,90h,C0h,FDh,CBh
  745F  db 0Dh,DEh,FDh,CBh,0Dh,A6h,FDh,CBh

  7467  11bec3         LD DE,C3BE            
  746A  1a             LD A,(DE)             
  746B  75             LD (HL),L             
  746C  fe03           CP 03                 
  746E  2809           JR Z,7479             
  7470  fe06           CP 06                 
  7472  2805           JR Z,7479             
  7474  fe04           CP 04                 
  7476  c29d76         JP NZ,769D            
L06_7479:      ; vient de 06:746E, 06:7472 ; non atteint par le parcours
  7479  cd2d7c         CALL 7C2D             
  747C  c8             RET Z                 
  747D  cd037c         CALL 7C03             
  7480  380c           JR C,748E             
  7482  21b405         LD HL,05B4            
  7485  cd410f         CALL 0F41             
  7488  cd6c38         CALL 386C             
  748B  cd670f         CALL 0F67             
L06_748E:      ; vient de 06:7480 ; non atteint par le parcours
  748E  cd3468         CALL 6834             
  7491  cd257b         CALL 7B25             
  7494  2805           JR Z,749B             
  7496  cda023         CALL 23A0             
  7499  1803           JR 749E               

L06_749B:      ; vient de 06:7494 ; non atteint par le parcours
  749B  cdbd23         CALL 23BD             
L06_749E:      ; vient de 06:7499 ; non atteint par le parcours
  749E  3a05c0         LD A,(C005)           
  74A1  fe03           CP 03                 
  74A3  cac473         JP Z,73C4             
  74A6  cd257b         CALL 7B25             
  74A9  200b           JR NZ,74B6            
  74AB  cbc7           SET 0,A               
  74AD  32b0d1         LD (D1B0),A           
  74B0  cdab6c         CALL 6CAB             
  74B3  c3cf73         JP 73CF               

L06_74B6:      ; vient de 06:74A9 ; non atteint par le parcours
  74B6  cd7023         CALL 2370             
  74B9  3ab4c1         LD A,(C1B4)           
  74BC  fe1c           CP 1C                 
  74BE  ca226b         JP Z,6B22             
  74C1  cd387b         CALL 7B38             
  74C4  ca9173         JP Z,7391             
  74C7  21b405         LD HL,05B4            
  74CA  cd410f         CALL 0F41             
  74CD  cd7823         CALL 2378             
  74D0  cd2e74         CALL 742E             
  74D3  cd5423         CALL 2354             
  74D6  cd2e74         CALL 742E             
  74D9  cd670f         CALL 0F67             
  74DC  cd9b78         CALL 789B             
  74DF  286e           JR Z,754F             
  74E1  cdee3d         CALL 3DEE             ; _clrScrn
  74E4  cd963e         CALL 3E96             
  74E7  3e60           LD A,60               
  74E9  cd7a3c         CALL 3C7A             
  74EC  fdcb0d9e       RES 3,(IY+13)         ; appflags
  74F0  fdcb0de6       SET 4,(IY+13)         ; appflags
  74F4  fdcb11fe       SET 7,(IY+17)         
  74F8  c8             RET Z                 
  74F9  210000         LD HL,0000            
  74FC  220fc0         LD (C00F),HL          ; _curRow
  74FF  21ca27         LD HL,27CA            
  7502  cdd03d         CALL 3DD0             ; _puts
  7505  210100         LD HL,0001            
  7508  220fc0         LD (C00F),HL          ; _curRow
  750B  21ff25         LD HL,25FF            
  750E  cdd03d         CALL 3DD0             ; _puts
  7511  fdcb1dfe       SET 7,(IY+29)         
  7515  fdcb0ce6       SET 4,(IY+12)         ; curLock (curflags)
  7519  c9             RET                   

  751A  db FDh,CBh,1Dh,BEh,FDh

; table de pointeurs vers du code
  751F  dw 0CCBh        ; L00_0CCB
  7521  dw 21A6h        ; L00_21A6
  7523  dw 0ECDh        ; L00_0ECD
  7525  dw 41CDh        ; L06_41CD

  7527  0f             RRCA                  
  7528  cd9b78         CALL 789B             
  752B  380a           JR C,7537             
  752D  af             XOR A                 
  752E  ed52           SBC HL,DE             
  7530  e5             PUSH HL               
  7531  cda97a         CALL 7AA9             
  7534  b7             OR A                  
  7535  1809           JR 7540               

L06_7537:      ; vient de 06:752B ; non atteint par le parcours
  7537  eb             EX DE,HL              
  7538  af             XOR A                 
  7539  ed52           SBC HL,DE             
  753B  e5             PUSH HL               
  753C  cda47a         CALL 7AA4             
  753F  37             SCF                   
L06_7540:      ; vient de 06:7535 ; non atteint par le parcours
  7540  44             LD B,H                
  7541  4d             LD C,L                
  7542  e1             POP HL                
  7543  3a89c0         LD A,(C089)           ; _OP1
  7546  cd222b         CALL 2B22             
  7549  cd670f         CALL 0F67             
  754C  cdc22a         CALL 2AC2             
L06_754F:      ; vient de 06:74DF ; non atteint par le parcours
  754F  cd427b         CALL 7B42             
L06_7552:      ; vient de 06:78C6 ; non atteint par le parcours
  7552  cd8075         CALL 7580             
  7555  3e38           LD A,38               
  7557  cd7a3c         CALL 3C7A             
  755A  cda075         CALL 75A0             
  755D  210100         LD HL,0001            
  7560  2269d0         LD (D069),HL          
  7563  7d             LD A,L                
  7564  323dd1         LD (D13D),A           
  7567  cd4a79         CALL 794A             
  756A  cd7a79         CALL 797A             
  756D  cdd979         CALL 79D9             
  7570  21f976         LD HL,76F9            
  7573  22a7c1         LD (C1A7),HL          
  7576  22abc1         LD (C1AB),HL          
  7579  21142d         LD HL,2D14            
  757C  22afc1         LD (C1AF),HL          
  757F  c9             RET                   

L06_7580:      ; vient de 06:739A, 06:7552 ; non atteint par le parcours
  7580  cdee3d         CALL 3DEE             ; _clrScrn
  7583  3e35           LD A,35               
  7585  cd7a3c         CALL 3C7A             
  7588  3e02           LD A,02               
  758A  32fec1         LD (C1FE),A           
  758D  c9             RET                   

L06_758E:      ; vient de 06:794D, 06:7990
  758E  3e01           LD A,01               
L06_7590:      ; partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) ; vient de 06:75A7
  7590  3210c0         LD (C010),A           ; _curCol
  7593  3e78           LD A,78               
  7595  1864           JR 75FB               

L06_7597:      ; vient de 06:7963, 06:79AD
  7597  3e01           LD A,01               
L06_7599:      ; partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) ; vient de 06:75BA
  7599  3210c0         LD (C010),A           ; _curCol
  759C  3e79           LD A,79               
  759E  185b           JR 75FB               

L06_75A0:      ; vient de 06:6B30, 06:755A
  75A0  97             SUB A                 
  75A1  320fc0         LD (C00F),A           ; _curRow
  75A4  3210c0         LD (C010),A           ; _curCol
  75A7  cd9075         CALL 7590             
  75AA  cdf975         CALL 75F9             
  75AD  cd7823         CALL 2378             
  75B0  d7             RST 10                
  75B1  eb             EX DE,HL              
  75B2  22d9c0         LD (C0D9),HL          
  75B5  cdc875         CALL 75C8             
  75B8  3e0b           LD A,0B               
  75BA  cd9975         CALL 7599             
  75BD  cdf975         CALL 75F9             
  75C0  cd5423         CALL 2354             
  75C3  d7             RST 10                
  75C4  eb             EX DE,HL              
  75C5  22dcc0         LD (C0DC),HL          
L06_75C8:      ; vient de 00:2CFC, 06:4457, 06:686F, 06:75B5, 06:75EA
  75C8  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  75CB  46             LD B,(HL)             
L06_75CC:      ; vient de 06:75D1
  75CC  23             INC HL                
  75CD  7e             LD A,(HL)             
  75CE  cdb63f         CALL 3FB6             ; _putc
  75D1  10f9           DJNZ 75CC             
  75D3  c3d77a         JP 7AD7               

L06_75D6:      ; vient de 06:73B3, 06:73C1
  75D6  cdd03d         CALL 3DD0             ; _puts
  75D9  3e0c           LD A,0C               
  75DB  cd506d         CALL 6D50             
  75DE  21cd0e         LD HL,0ECD            
  75E1  cd410f         CALL 0F41             
  75E4  cd4f22         CALL 224F             
  75E7  cd670f         CALL 0F67             
  75EA  18dc           JR 75C8               

L06_75EC:      ; vient de 06:68D0, 06:69C3, 06:6A79
  75EC  3e01           LD A,01               
  75EE  3210c0         LD (C010),A           ; _curCol
  75F1  3e65           LD A,65               
  75F3  cdb63f         CALL 3FB6             ; _putc
  75F6  cdff75         CALL 75FF             
L06_75F9:      ; `_putc` ; avec A = 3Dh ; 6 références
  75F9  3e3d           LD A,3D               
L06_75FB:      ; vient de 06:7595, 06:759E, 06:763A
  75FB  cdb63f         CALL 3FB6             ; _putc
  75FE  c9             RET                   

L06_75FF:      ; vient de 06:75F6, 06:7950, 06:7966, 06:79B0
  75FF  2a69d0         LD HL,(D069)          
L06_7602:      ; vient de 06:799A
  7602  0680           LD B,80               
  7604  11e803         LD DE,03E8            
  7607  cd0701         CALL 0107             
  760A  3812           JR C,761E             
  760C  cd3076         CALL 7630             
  760F  116400         LD DE,0064            
L06_7612:      ; vient de 06:7624
  7612  cd3076         CALL 7630             
  7615  110a00         LD DE,000A            
L06_7618:      ; vient de 06:762C
  7618  cd3076         CALL 7630             
L06_761B:      ; vient de 06:762E
  761B  7d             LD A,L                
  761C  181b           JR 7639               

L06_761E:      ; vient de 06:760A
  761E  116400         LD DE,0064            
  7621  cd0701         CALL 0107             
  7624  30ec           JR NC,7612            
  7626  110a00         LD DE,000A            
  7629  cd0701         CALL 0107             
  762C  30ea           JR NC,7618            
  762E  18eb           JR 761B               

L06_7630:      ; vient de 06:760C, 06:7612, 06:7618
  7630  97             SUB A                 
  7631  1801           JR 7634               

L06_7633:      ; vient de 06:7636
  7633  3c             INC A                 
L06_7634:      ; vient de 06:7631
  7634  ed52           SBC HL,DE             
  7636  30fb           JR NC,7633            
  7638  19             ADD HL,DE             
L06_7639:      ; vient de 06:761C
  7639  80             ADD A,B               
  763A  18bf           JR 75FB               

L06_763C:      ; vient de 06:79B9
  763C  cd8f7a         CALL 7A8F             
  763F  d8             RET C                 
  7640  c3ea78         JP 78EA               

L06_7643:      ; vient de 06:7959, 06:79A3
  7643  cd947a         CALL 7A94             
  7646  dad77a         JP C,7AD7             
  7649  c3e278         JP 78E2               

L06_764C:      ; vient de 06:796F
  764C  cd8f7a         CALL 7A8F             
  764F  3803           JR C,7654             
  7651  c3ea78         JP 78EA               

L06_7654:      ; vient de 06:764F
  7654  cd8176         CALL 7681             
  7657  cd5423         CALL 2354             
  765A  d7             RST 10                
  765B  cb47           BIT 0,A               
  765D  2005           JR NZ,7664            
  765F  cdc711         CALL 11C7             ; _op1set1
  7662  1809           JR 766D               

L06_7664:      ; vient de 06:765D
  7664  cdc711         CALL 11C7             ; _op1set1
  7667  cd1c12         CALL 121C             ; _OP2SET0
  766A  cdf10f         CALL 0FF1             
L06_766D:      ; vient de 06:7662
  766D  cd202d         CALL 2D20             
L06_7670:      ; vient de 06:4205, 06:4485
  7670  3a5cd0         LD A,(D05C)           
  7673  2a5dd0         LD HL,(D05D)          
  7676  cd8018         CALL 1880             ; _load_ram_ahl
  7679  97             SUB A                 
  767A  77             LD (HL),A             
  767B  219fc0         LD HL,C09F            ; adresse de _OP3
  767E  c3da78         JP 78DA               

L06_7681:      ; vient de 06:447F, 06:7654
  7681  cd274e         CALL 4E27             
  7684  cdbe3a         CALL 3ABE             
  7687  af             XOR A                 
  7688  219fc0         LD HL,C09F            ; adresse de _OP3
  768B  cd322d         CALL 2D32             
  768E  cd4f41         CALL 414F             
  7691  c9             RET                   

L06_7692:      ; vient de 06:7733, 06:779C, 06:786F, 06:79C3
  7692  0e1f           LD C,1F               
  7694  1802           JR 7698               

  7696  db 0Eh,20h

L06_7698:      ; vient de 06:7694
  7698  3e04           LD A,04               
  769A  c3c44e         JP 4EC4               

L06_769D:      ; vient de 06:7476 ; non atteint par le parcours
  769D  fec1           CP C1                 
  769F  ca9173         JP Z,7391             
L06_76A2:      ; vient de 06:6B5A
  76A2  fe03           CP 03                 
  76A4  c8             RET Z                 
  76A5  fe16           CP 16                 
  76A7  c8             RET Z                 
  76A8  fe17           CP 17                 
  76AA  c8             RET Z                 
  76AB  57             LD D,A                
  76AC  3e20           LD A,20               
  76AE  b9             CP C                  
  76AF  c8             RET Z                 
  76B0  7a             LD A,D                
  76B1  fdcb10a6       RES 4,(IY+16)         
  76B5  c3674c         JP 4C67               

  76B8  db CDh,AEh,7Ah,11h,02h,00h,CDh,07h,01h

  76C1  db "8A+''i"

  76C6  db D0h,3Eh,01h,CDh,4Ah,79h,CDh,7Ah,79h,CDh,73h,78h,CDh

  76D3  96             SUB (HL)              
  76D4  76             HALT                  
  76D5  2a69d0         LD HL,(D069)          
  76D8  23             INC HL                
  76D9  2269d0         LD (D069),HL          
  76DC  3ab0d1         LD A,(D1B0)           
  76DF  ee10           XOR 10                
  76E1  32b0d1         LD (D1B0),A           
  76E4  3e04           LD A,04               
  76E6  1868           JR 7750               

L06_76E8:      ; vient de 06:77AC ; non atteint par le parcours
  76E8  ed5b69d0       LD DE,(D069)          
  76EC  210100         LD HL,0001            
  76EF  cd0701         CALL 0107             
  76F2  3ab0d1         LD A,(D1B0)           
  76F5  d8             RET C                 
  76F6  cb67           BIT 4,A               
  76F8  c9             RET                   

  76F9  db FEh,06h,28h,04h,FEh,04h,20h,55h,CDh,09h,7Ah,3Ah,B0h,D1h,EEh,10h
  7709  db 32h,B0h,D1h,CBh,67h,20h,3Ch,EDh,5Bh,69h,D0h,13h,EDh,53h,69h,D0h
  7719  db 3Ah,0Fh,C0h,FEh,03h,38h,23h,CDh

  7721  96             SUB (HL)              
  7722  76             HALT                  
  7723  cdc43a         CALL 3AC4             
  7726  cdc43a         CALL 3AC4             
  7729  cdac4e         CALL 4EAC             
  772C  cd997a         CALL 7A99             
  772F  3805           JR C,7736             
  7731  2803           JR Z,7736             
  7733  cd9276         CALL 7692             
L06_7736:      ; vient de 06:772F, 06:7731 ; non atteint par le parcours
  7736  cd4879         CALL 7948             
  7739  cd997a         CALL 7A99             
  773C  3815           JR C,7753             
  773E  cdd478         CALL 78D4             
  7741  1810           JR 7753               

  7743  3a0fc0         LD A,(C00F)           ; _curRow
  7746  3c             INC A                 
  7747  cd4a79         CALL 794A             
  774A  1807           JR 7753               

  774C  db 3Ah,0Fh,C0h,3Ch

L06_7750:      ; vient de 06:76E6 ; non atteint par le parcours
  7750  320fc0         LD (C00F),A           ; _curRow
L06_7753:      ; vient de 06:773C, 06:7741, 06:774A ; non atteint par le parcours
  7753  c3d979         JP 79D9               

  7756  db FEh,03h,C2h,B7h,77h,CDh,E8h,79h,CDh,E8h,76h,CAh

  7762  b8             CP B                  
  7763  76             HALT                  
  7764  ee10           XOR 10                
  7766  cb67           BIT 4,A               
  7768  2805           JR Z,776F             
  776A  1b             DEC DE                
  776B  ed5369d0       LD (D069),DE          
L06_776F:      ; vient de 06:7768 ; non atteint par le parcours
  776F  32b0d1         LD (D1B0),A           
  7772  3a0fc0         LD A,(C00F)           ; _curRow
  7775  3d             DEC A                 
  7776  213dd1         LD HL,D13D            
  7779  be             CP (HL)               
  777A  302d           JR NC,77A9            
  777C  cdbf4e         CALL 4EBF             
  777F  cdca7a         CALL 7ACA             
  7782  cdce7a         CALL 7ACE             
  7785  3a3dd1         LD A,(D13D)           
  7788  320fc0         LD (C00F),A           ; _curRow
  778B  cdd03a         CALL 3AD0             
  778E  cdd03a         CALL 3AD0             
  7791  cdae7a         CALL 7AAE             
  7794  2b             DEC HL                
  7795  cd9c7a         CALL 7A9C             
  7798  3805           JR C,779F             
  779A  2803           JR Z,779F             
  779C  cd9276         CALL 7692             
L06_779F:      ; vient de 06:7798, 06:779A ; non atteint par le parcours
  779F  cd7378         CALL 7873             
  77A2  cd4d79         CALL 794D             
  77A5  3a0fc0         LD A,(C00F)           ; _curRow
  77A8  3c             INC A                 
L06_77A9:      ; vient de 06:777A ; non atteint par le parcours
  77A9  320fc0         LD (C00F),A           ; _curRow
  77AC  cde876         CALL 76E8             
  77AF  2803           JR Z,77B4             
  77B1  d4a168         CALL NC,68A1          
L06_77B4:      ; vient de 06:77AF ; non atteint par le parcours
  77B4  c3d979         JP 79D9               

  77B7  db FEh,16h,C8h,FEh,96h,20h,38h,CDh,99h,7Ah,38h,2Bh,CDh,40h

  77C5  2ecd           LD L,CD               
  77C7  96             SUB (HL)              
  77C8  76             HALT                  
  77C9  cdc22a         CALL 2AC2             
  77CC  cd5423         CALL 2354             
  77CF  cdec16         CALL 16EC             
  77D2  ed4b69d0       LD BC,(D069)          
  77D6  210100         LD HL,0001            
  77D9  cd1c2b         CALL 2B1C             
  77DC  cd7823         CALL 2378             
  77DF  cdec16         CALL 16EC             
  77E2  ed4b69d0       LD BC,(D069)          
  77E6  210100         LD HL,0001            
  77E9  cd1c2b         CALL 2B1C             
  77EC  184a           JR 7838               

  77EE  fdcb05ee       SET 5,(IY+5)          ; textflags
  77F2  cd134d         CALL 4D13             
  77F5  c9             RET                   

  77F6  fe9a           CP 9A                 
  77F8  c29278         JP NZ,7892            
  77FB  cd097a         CALL 7A09             
  77FE  cdc22a         CALL 2AC2             
  7801  cd8278         CALL 7882             
  7804  cd5423         CALL 2354             
  7807  cdec16         CALL 16EC             
L06_780A:
  780A  ed4b69d0       LD BC,(D069)          
  780E  0b             DEC BC                
  780F  210100         LD HL,0001            
  7812  cd222b         CALL 2B22             
  7815  cdc711         CALL 11C7             ; _op1set1
  7818  2a69d0         LD HL,(D069)          
  781B  cd4238         CALL 3842             
  781E  cd7823         CALL 2378             
  7821  cdec16         CALL 16EC             
  7824  ed4b69d0       LD BC,(D069)          
  7828  0b             DEC BC                
  7829  210100         LD HL,0001            
  782C  cd222b         CALL 2B22             
  782F  cd2112         CALL 1221             ; _OP1SET0
  7832  2a69d0         LD HL,(D069)          
  7835  cd4238         CALL 3842             
L06_7838:      ; vient de 06:77EC
  7838  3ab0d1         LD A,(D1B0)           
  783B  cb67           BIT 4,A               
  783D  280c           JR Z,784B             
  783F  cba7           RES 4,A               
  7841  32b0d1         LD (D1B0),A           
  7844  3a0fc0         LD A,(C00F)           ; _curRow
  7847  3d             DEC A                 
  7848  320fc0         LD (C00F),A           ; _curRow
L06_784B:      ; vient de 06:783D
  784B  3a0fc0         LD A,(C00F)           ; _curRow
  784E  f5             PUSH AF               
  784F  cdca7a         CALL 7ACA             
  7852  cdce7a         CALL 7ACE             
  7855  f1             POP AF                
  7856  320fc0         LD (C00F),A           ; _curRow
  7859  cd5f78         CALL 785F             
  785C  c3d979         JP 79D9               

L06_785F:      ; vient de 06:7859
  785F  cd4d79         CALL 794D             
  7862  3a0fc0         LD A,(C00F)           ; _curRow
  7865  fe03           CP 03                 
  7867  da7a79         JP C,797A             
  786A  cd997a         CALL 7A99             
  786D  d8             RET C                 
  786E  c8             RET Z                 
  786F  cd9276         CALL 7692             
  7872  c9             RET                   

L06_7873:      ; vient de 06:779F ; non atteint par le parcours
  7873  ed5b69d0       LD DE,(D069)          
  7877  210100         LD HL,0001            
  787A  cd0701         CALL 0107             
  787D  d0             RET NC                
  787E  cdac4e         CALL 4EAC             
  7881  c9             RET                   

L06_7882:      ; vient de 06:7801 ; non atteint par le parcours
  7882  21b405         LD HL,05B4            
  7885  cd410f         CALL 0F41             
  7888  212800         LD HL,0028            
  788B  cd1a24         CALL 241A             
  788E  cd670f         CALL 0F67             
  7891  c9             RET                   

L06_7892:      ; vient de 06:77F8 ; non atteint par le parcours
  7892  fec1           CP C1                 
  7894  2003           JR NZ,7899            
  7896  c39473         JP 7394               

L06_7899:      ; vient de 06:7894 ; non atteint par le parcours
  7899  180c           JR 78A7               

L06_789B:      ; vient de 06:74DC, 06:7528 ; non atteint par le parcours
  789B  cda97a         CALL 7AA9             
  789E  e5             PUSH HL               
  789F  cda47a         CALL 7AA4             
  78A2  d1             POP DE                
  78A3  cd0701         CALL 0107             
  78A6  c9             RET                   

L06_78A7:      ; vient de 06:7899 ; non atteint par le parcours
  78A7  fe8d           CP 8D                 
  78A9  c2674c         JP NZ,4C67            
  78AC  cd402e         CALL 2E40             
  78AF  cdc22a         CALL 2AC2             
  78B2  cd7823         CALL 2378             
  78B5  cdc978         CALL 78C9             
  78B8  cd5423         CALL 2354             
  78BB  cdc978         CALL 78C9             
  78BE  3ab0d1         LD A,(D1B0)           
  78C1  cba7           RES 4,A               
  78C3  32b0d1         LD (D1B0),A           
  78C6  c35275         JP 7552               

L06_78C9:      ; vient de 06:78B5, 06:78BB ; non atteint par le parcours
  78C9  d7             RST 10                
  78CA  cd0520         CALL 2005             ; _delvar
  78CD  210000         LD HL,0000            
  78D0  cd181f         CALL 1F18             ; _CREATERLIST
  78D3  c9             RET                   

L06_78D4:      ; vient de 06:68D6, 06:69C9, 06:6A87, 06:773E, 06:7A1A
  78D4  cd2c2d         CALL 2D2C             
  78D7  cd0979         CALL 7909             
L06_78DA:      ; 9 références
  78DA  fdcb0e8e       RES 1,(IY+14)         
  78DE  cdac3a         CALL 3AAC             
  78E1  c9             RET                   

L06_78E2:      ; vient de 06:7649
  78E2  cd2c2d         CALL 2D2C             
  78E5  cd1379         CALL 7913             
  78E8  18f0           JR 78DA               

L06_78EA:      ; vient de 06:7640, 06:7651
  78EA  cd2c2d         CALL 2D2C             
  78ED  cd0e79         CALL 790E             
  78F0  18e8           JR 78DA               

L06_78F2:      ; vient de 06:7909, 06:79E2
  78F2  3ab0d1         LD A,(D1B0)           
  78F5  cb67           BIT 4,A               
  78F7  2805           JR Z,78FE             
L06_78F9:      ; vient de 06:790E
  78F9  cd5423         CALL 2354             
  78FC  1803           JR 7901               

L06_78FE:      ; vient de 06:78F7, 06:7913
  78FE  cd7823         CALL 2378             
L06_7901:      ; vient de 06:78FC
  7901  d7             RST 10                
  7902  2a69d0         LD HL,(D069)          
  7905  cd9c38         CALL 389C             
  7908  c9             RET                   

L06_7909:      ; vient de 06:78D7
  7909  cdf278         CALL 78F2             
  790C  1808           JR 7916               

L06_790E:      ; vient de 06:78ED
  790E  cdf978         CALL 78F9             
  7911  1803           JR 7916               

L06_7913:      ; vient de 06:78E5
  7913  cdfe78         CALL 78FE             
L06_7916:      ; 6 références
  7916  2189c0         LD HL,C089            ; adresse de _OP1
  7919  118ad1         LD DE,D18A            
  791C  cd2611         CALL 1126             ; _MOV10B
  791F  23             INC HL                
  7920  cd2611         CALL 1126             ; _MOV10B
  7923  2189c0         LD HL,C089            ; adresse de _OP1
  7926  3e15           LD A,15               
  7928  cb46           BIT 0,(HL)            
  792A  2007           JR NZ,7933            
  792C  cdde2f         CALL 2FDE             
  792F  219fc0         LD HL,C09F            ; adresse de _OP3
  7932  c9             RET                   

L06_7933:      ; vient de 06:792A
  7933  fdcb0cc6       SET 0,(IY+12)         ; curflags
  7937  3aefc3         LD A,(C3EF)           
  793A  32f0c3         LD (C3F0),A           
  793D  cdbe2b         CALL 2BBE             
  7940  fdcb0c86       RES 0,(IY+12)         ; curflags
  7944  2149d1         LD HL,D149            
  7947  c9             RET                   

L06_7948:      ; vient de 06:7736 ; non atteint par le parcours
  7948  3e03           LD A,03               
L06_794A:      ; vient de 06:7567, 06:7747 ; non atteint par le parcours
  794A  320fc0         LD (C00F),A           ; _curRow
L06_794D:      ; vient de 06:77A2, 06:785F
  794D  cd8e75         CALL 758E             
  7950  cdff75         CALL 75FF             
  7953  cdf975         CALL 75F9             
  7956  cdbe3a         CALL 3ABE             
  7959  cd4376         CALL 7643             
  795C  3a0fc0         LD A,(C00F)           ; _curRow
  795F  3c             INC A                 
  7960  320fc0         LD (C00F),A           ; _curRow
  7963  cd9775         CALL 7597             
  7966  cdff75         CALL 75FF             
  7969  cdf975         CALL 75F9             
  796C  cdbe3a         CALL 3ABE             
  796F  cd4c76         CALL 764C             
  7972  3a0fc0         LD A,(C00F)           ; _curRow
  7975  3d             DEC A                 
  7976  320fc0         LD (C00F),A           ; _curRow
  7979  c9             RET                   

L06_797A:      ; vient de 06:756A, 06:7867
  797A  cda97a         CALL 7AA9             
  797D  cdc37a         CALL 7AC3             
  7980  3009           JR NC,798B            
  7982  e5             PUSH HL               
  7983  cda47a         CALL 7AA4             
  7986  cdc37a         CALL 7AC3             
  7989  e1             POP HL                
  798A  d8             RET C                 
L06_798B:      ; vient de 06:7980
  798B  3e03           LD A,03               
  798D  320fc0         LD (C00F),A           ; _curRow
  7990  cd8e75         CALL 758E             
  7993  2a69d0         LD HL,(D069)          
  7996  23             INC HL                
  7997  2269d0         LD (D069),HL          
  799A  cd0276         CALL 7602             
  799D  cdf975         CALL 75F9             
  79A0  cdbe3a         CALL 3ABE             
  79A3  cd4376         CALL 7643             
  79A6  3a0fc0         LD A,(C00F)           ; _curRow
  79A9  3c             INC A                 
  79AA  320fc0         LD (C00F),A           ; _curRow
  79AD  cd9775         CALL 7597             
  79B0  cdff75         CALL 75FF             
  79B3  cdf975         CALL 75F9             
  79B6  cdbe3a         CALL 3ABE             
  79B9  cd3c76         CALL 763C             
  79BC  cd997a         CALL 7A99             
  79BF  3805           JR C,79C6             
  79C1  2803           JR Z,79C6             
  79C3  cd9276         CALL 7692             
L06_79C6:      ; vient de 06:79BF, 06:79C1
  79C6  2a69d0         LD HL,(D069)          
  79C9  2b             DEC HL                
  79CA  2269d0         LD (D069),HL          
  79CD  3e01           LD A,01               
  79CF  320fc0         LD (C00F),A           ; _curRow
  79D2  c9             RET                   

L06_79D3:      ; vient de 06:6885, 06:68D9
  79D3  97             SUB A                 
  79D4  cbe7           SET 4,A               
  79D6  32b0d1         LD (D1B0),A           
L06_79D9:      ; vient de 06:756D, 06:7753, 06:77B4, 06:785C
  79D9  cdca4b         CALL 4BCA             
  79DC  cd997a         CALL 7A99             
  79DF  dabf4b         JP C,4BBF             
  79E2  cdf278         CALL 78F2             
  79E5  c3b44b         JP 4BB4               

  79E8  cd6e30         CALL 306E             
  79EB  201c           JR NZ,7A09            
  79ED  3ab0d1         LD A,(D1B0)           
  79F0  cb67           BIT 4,A               
  79F2  201a           JR NZ,7A0E            
  79F4  ed5b69d0       LD DE,(D069)          
  79F8  210100         LD HL,0001            
  79FB  cd0701         CALL 0107             
  79FE  300e           JR NC,7A0E            
  7A00  cd997a         CALL 7A99             
  7A03  3009           JR NC,7A0E            
  7A05  cd402e         CALL 2E40             
  7A08  c9             RET                   

L06_7A09:      ; 6 références
  7A09  cd6e30         CALL 306E             
  7A0C  2003           JR NZ,7A11            
L06_7A0E:      ; vient de 06:79F2, 06:79FE, 06:7A03
  7A0E  33             INC SP                
  7A0F  33             INC SP                
  7A10  c9             RET                   

L06_7A11:      ; vient de 06:7A0C
  7A11  21b405         LD HL,05B4            
  7A14  cd410f         CALL 0F41             
  7A17  cd217a         CALL 7A21             
  7A1A  cdd478         CALL 78D4             
  7A1D  cd670f         CALL 0F67             
  7A20  c9             RET                   

L06_7A21:      ; vient de 06:7A17, 06:7BA2
  7A21  cd522e         CALL 2E52             
  7A24  fdcb056e       BIT 5,(IY+5)          ; textflags
  7A28  c8             RET Z                 
  7A29  cdd10f         CALL 0FD1             
  7A2C  2817           JR Z,7A45             
  7A2E  3ab4c1         LD A,(C1B4)           
  7A31  fe10           CP 10                 
  7A33  c2b00e         JP NZ,0EB0            
  7A36  df             RST 18                
  7A37  cd8723         CALL 2387             
  7A3A  cddf16         CALL 16DF             
  7A3D  f5             PUSH AF               
  7A3E  cdb621         CALL 21B6             
  7A41  f1             POP AF                
  7A42  cab00e         JP Z,0EB0             
L06_7A45:      ; vient de 06:7A2C
  7A45  3ab0d1         LD A,(D1B0)           
  7A48  cb67           BIT 4,A               
  7A4A  2805           JR Z,7A51             
  7A4C  cd4a23         CALL 234A             
  7A4F  1809           JR 7A5A               

L06_7A51:      ; vient de 06:7A4A
  7A51  cd6b23         CALL 236B             
  7A54  212800         LD HL,0028            
  7A57  cd1a24         CALL 241A             
L06_7A5A:      ; vient de 06:7A4F
  7A5A  cd9261         CALL 6192             
  7A5D  cdec16         CALL 16EC             
  7A60  cd857a         CALL 7A85             
  7A63  3ab4c1         LD A,(C1B4)           
  7A66  fe10           CP 10                 
  7A68  c4c22a         CALL NZ,2AC2          
  7A6B  3ab0d1         LD A,(D1B0)           
  7A6E  cb67           BIT 4,A               
  7A70  c0             RET NZ                
  7A71  cd8f7a         CALL 7A8F             
  7A74  d0             RET NC                
  7A75  cd5423         CALL 2354             
  7A78  d7             RST 10                
  7A79  eb             EX DE,HL              
  7A7A  cd0035         CALL 3500             
  7A7D  cdc711         CALL 11C7             ; _op1set1
  7A80  df             RST 18                
  7A81  cd7823         CALL 2378             
  7A84  d7             RST 10                
L06_7A85:      ; partie de l'écran second éditeur de listes (contexte 06:6824h) ; vient de 06:7A60
  7A85  ed4b69d0       LD BC,(D069)          
  7A89  cd8e34         CALL 348E             
  7A8C  c3881d         JP 1D88               

L06_7A8F:      ; vient de 06:763C, 06:764C, 06:7A71
  7A8F  cda47a         CALL 7AA4             
  7A92  1808           JR 7A9C               

L06_7A94:      ; vient de 06:7643
  7A94  cda97a         CALL 7AA9             
  7A97  1803           JR 7A9C               

L06_7A99:      ; 13 références
  7A99  cdae7a         CALL 7AAE             
L06_7A9C:      ; vient de 06:7795, 06:7A92, 06:7A97
  7A9C  ed5b69d0       LD DE,(D069)          
  7AA0  cd0701         CALL 0107             
  7AA3  c9             RET                   

L06_7AA4:      ; 9 références
  7AA4  cd5423         CALL 2354             
  7AA7  1808           JR 7AB1               

L06_7AA9:      ; vient de 06:7531, 06:789B, 06:797A, 06:7A94
  7AA9  cd7823         CALL 2378             
  7AAC  1803           JR 7AB1               

L06_7AAE:      ; vient de 06:7791, 06:7A99
  7AAE  cdb87a         CALL 7AB8             
L06_7AB1:      ; vient de 06:7AA7, 06:7AAC
  7AB1  d7             RST 10                
  7AB2  62             LD H,D                
  7AB3  6b             LD L,E                
  7AB4  cd3300         CALL 0033             
  7AB7  c9             RET                   

L06_7AB8:      ; vient de 06:7AAE
  7AB8  3ab0d1         LD A,(D1B0)           
  7ABB  cb67           BIT 4,A               
  7ABD  ca7823         JP Z,2378             
  7AC0  c35423         JP 2354               

L06_7AC3:      ; vient de 06:797D, 06:7986
  7AC3  110200         LD DE,0002            
  7AC6  cd0701         CALL 0107             
  7AC9  c9             RET                   

L06_7ACA:      ; vient de 06:777F, 06:784F
  7ACA  3e03           LD A,03               
  7ACC  1802           JR 7AD0               

L06_7ACE:      ; vient de 06:7782, 06:7852
  7ACE  3e04           LD A,04               
L06_7AD0:      ; vient de 06:7ACC
  7AD0  320fc0         LD (C00F),A           ; _curRow
L06_7AD3:      ; vient de 00:2BCA, 06:57B4, 06:6467
  7AD3  97             SUB A                 
  7AD4  3210c0         LD (C010),A           ; _curCol
L06_7AD7:      ; vient de 06:75D3, 06:7646
  7AD7  cdb63c         CALL 3CB6             
  7ADA  c9             RET                   

L06_7ADB:      ; vient de 06:73B9
  7ADB  cd2c12         CALL 122C             ; _ZEROOP1
  7ADE  21bad1         LD HL,D1BA            
  7AE1  1806           JR 7AE9               

L06_7AE3:      ; vient de 06:73AB
  7AE3  cd2c12         CALL 122C             ; _ZEROOP1
  7AE6  21b1d1         LD HL,D1B1            
L06_7AE9:      ; vient de 06:7AE1
  7AE9  1189c0         LD DE,C089            ; adresse de _OP1
  7AEC  3e04           LD A,04               
  7AEE  12             LD (DE),A             
  7AEF  13             INC DE                
  7AF0  7e             LD A,(HL)             
  7AF1  fe00           CP 00                 
  7AF3  280c           JR Z,7B01             
  7AF5  fe09           CP 09                 
  7AF7  3008           JR NC,7B01            
  7AF9  3c             INC A                 
  7AFA  4f             LD C,A                
  7AFB  0600           LD B,00               
  7AFD  edb0           LDIR                  
  7AFF  d7             RST 10                
  7B00  d0             RET NC                
L06_7B01:      ; vient de 06:7AF3, 06:7AF7
  7B01  cd067b         CALL 7B06             
  7B04  37             SCF                   
  7B05  c9             RET                   

L06_7B06:      ; vient de 06:7B01
  7B06  cd2c12         CALL 122C             ; _ZEROOP1
  7B09  cdc03b         CALL 3BC0             
  7B0C  cd4e7b         CALL 7B4E             
  7B0F  cdae3b         CALL 3BAE             
  7B12  183f           JR 7B53               

L06_7B14:      ; partie de l'écran calculs statistiques (menu CALC) (contexte 06:6AE1h) ; vient de 06:6B19
  7B14  cd257b         CALL 7B25             
  7B17  2805           JR Z,7B1E             
L06_7B19:      ; vient de 00:2ACE
  7B19  cd357b         CALL 7B35             
  7B1C  1803           JR 7B21               

L06_7B1E:      ; vient de 00:2AD4, 06:7B17
  7B1E  cd307b         CALL 7B30             
L06_7B21:      ; vient de 06:7B1C
  7B21  c0             RET NZ                
  7B22  c3d50e         JP 0ED5               

L06_7B25:      ; vient de 06:73D2, 06:7491, 06:74A6, 06:7B14
  7B25  3ab0d1         LD A,(D1B0)           
  7B28  cb47           BIT 0,A               
  7B2A  c9             RET                   

L06_7B2B:      ; vient de 00:3D88
  7B2B  cdb43b         CALL 3BB4             
  7B2E  1808           JR 7B38               

L06_7B30:      ; vient de 00:3D7C, 06:7B1E
  7B30  cdae3b         CALL 3BAE             
  7B33  1803           JR 7B38               

L06_7B35:      ; vient de 00:3D82, 06:7B19
  7B35  cdc03b         CALL 3BC0             
L06_7B38:      ; vient de 00:3BBA, 06:74C1, 06:7B2E, 06:7B33
  7B38  118ac0         LD DE,C08A            ; adresse de _OP1EXPM
  7B3B  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  7B3E  cdc724         CALL 24C7             
  7B41  c9             RET                   

L06_7B42:      ; vient de 06:6B25, 06:754F
  7B42  cdcd7b         CALL 7BCD             
  7B45  cd5423         CALL 2354             
  7B48  cd537b         CALL 7B53             
  7B4B  cd7823         CALL 2378             
L06_7B4E:      ; vient de 06:7B0C
  7B4E  11b1d1         LD DE,D1B1            
  7B51  1803           JR 7B56               

L06_7B53:      ; vient de 06:7B12, 06:7B48
  7B53  11bad1         LD DE,D1BA            
L06_7B56:      ; vient de 06:7B51
  7B56  218ac0         LD HL,C08A            ; adresse de _OP1EXPM
  7B59  010900         LD BC,0009            
  7B5C  edb0           LDIR                  
  7B5E  c9             RET                   

L06_7B5F:      ; vient de 06:47D2, 06:7264
  7B5F  cd963e         CALL 3E96             
  7B62  21897b         LD HL,7B89            
  7B65  cd410f         CALL 0F41             
  7B68  cd6948         CALL 4869             
  7B6B  1838           JR 7BA5               

L06_7B6D:      ; vient de 06:437C, 06:4403
  7B6D  21897b         LD HL,7B89            
  7B70  cd410f         CALL 0F41             
  7B73  fdcb0166       BIT 4,(IY+1)          
  7B77  2037           JR NZ,7BB0            
  7B79  cda944         CALL 44A9             
  7B7C  1827           JR 7BA5               

L06_7B7E:      ; partie de l'écran réglage des axes (AXES) (contexte 06:405Fh) ; vient de 06:4256
  7B7E  21897b         LD HL,7B89            
  7B81  cd410f         CALL 0F41             
  7B84  cda640         CALL 40A6             
  7B87  181c           JR 7BA5               

L06_7B89:      ; reprise après une erreur, filets posés en 06:7B62, 06:7BDF, 06:7B7E, 06:7B6D, 06:7B91
  7B89  cd8d4f         CALL 4F8D             
  7B8C  1828           JR 7BB6               

  7B8E  cdcd7b         CALL 7BCD             
  7B91  21897b         LD HL,7B89            
  7B94  cd410f         CALL 0F41             
  7B97  cd6e30         CALL 306E             
  7B9A  2814           JR Z,7BB0             
  7B9C  fdcb0166       BIT 4,(IY+1)          
  7BA0  200e           JR NZ,7BB0            
  7BA2  cd217a         CALL 7A21             
L06_7BA5:      ; vient de 06:7B6B, 06:7B7C, 06:7B87, 06:7BFC, 06:7C01
  7BA5  cd8d4f         CALL 4F8D             
  7BA8  1809           JR 7BB3               

L06_7BAA:      ; vient de 06:7391 ; non atteint par le parcours
  7BAA  21b67b         LD HL,7BB6            
  7BAD  cd410f         CALL 0F41             
L06_7BB0:      ; vient de 06:7B77, 06:7B9A, 06:7BA0, 06:7BE9, 06:7BF4
  7BB0  cd402e         CALL 2E40             
L06_7BB3:      ; vient de 06:7BA8
  7BB3  cd670f         CALL 0F67             
L06_7BB6:      ; reprise après une erreur, filet posé en 06:7BAA ; vient de 06:7B8C
  7BB6  fdcb1dbe       RES 7,(IY+29)         
  7BBA  cdcd7b         CALL 7BCD             
L06_7BBD:      ; vient de 06:7BDD
  7BBD  cd963e         CALL 3E96             
  7BC0  cdc106         CALL 06C1             
  7BC3  fdcb0ca6       RES 4,(IY+12)         ; curLock (curflags)
  7BC7  cda005         CALL 05A0             
  7BCA  c3881d         JP 1D88               

L06_7BCD:      ; vient de 06:7B42, 06:7B8E, 06:7BBA
  7BCD  fdcb08b6       RES 6,(IY+8)          
  7BD1  fdcb08ae       RES 5,(IY+8)          
  7BD5  c9             RET                   

L06_7BD6:      ; routine de contexte, rangée comme troisième routine en 06:6B39 ; routine de contexte, rangée comme troisième routine en 06:54A4 ; vient de 06:5727
  7BD6  cd8061         CALL 6180             
  7BD9  fdcb019e       RES 3,(IY+1)          
  7BDD  18de           JR 7BBD               

L06_7BDF:      ; partie de l'écran conditions initiales des équations différentielles (contexte 06:4529h) ; vient de 06:44D3
  7BDF  21897b         LD HL,7B89            
  7BE2  cd410f         CALL 0F41             
  7BE5  fdcb0166       BIT 4,(IY+1)          
  7BE9  20c5           JR NZ,7BB0            
  7BEB  cd6e30         CALL 306E             
  7BEE  200e           JR NZ,7BFE            
  7BF0  3a66d0         LD A,(D066)           
  7BF3  3d             DEC A                 
  7BF4  28ba           JR Z,7BB0             
  7BF6  cd5e4f         CALL 4F5E             
  7BF9  cd8745         CALL 4587             
  7BFC  18a7           JR 7BA5               

L06_7BFE:      ; vient de 06:7BEE
  7BFE  cd3645         CALL 4536             
  7C01  18a2           JR 7BA5               

L06_7C03:      ; vient de 06:7436, 06:747D
  7C03  3e04           LD A,04               
L06_7C05:      ; vient de 00:2CEA, 06:4391, 06:6B01
  7C05  21b405         LD HL,05B4            
  7C08  cd410f         CALL 0F41             
  7C0B  cd4a7c         CALL 7C4A             
  7C0E  cd670f         CALL 0F67             
  7C11  fdcb05a6       RES 4,(IY+5)          ; textflags
  7C15  d7             RST 10                
  7C16  d8             RET C                 
  7C17  e61f           AND 1F                
  7C19  c9             RET                   

L06_7C1A:      ; vient de 00:2CD8
  7C1A  cd063b         CALL 3B06             
  7C1D  cddc2b         CALL 2BDC             
  7C20  cd274e         CALL 4E27             
  7C23  3a0fce         LD A,(CE0F)           
  7C26  b7             OR A                  
  7C27  c2e24e         JP NZ,4EE2            
  7C2A  c3fd4e         JP 4EFD               

L06_7C2D:      ; vient de 06:6AFB, 06:7479
  7C2D  cd882b         CALL 2B88             
  7C30  2a5dd0         LD HL,(D05D)          
  7C33  118bc0         LD DE,C08B            ; adresse de _OP1EXPL
  7C36  b7             OR A                  
  7C37  ed52           SBC HL,DE             
  7C39  c8             RET Z                 
  7C3A  7d             LD A,L                
  7C3B  328ac0         LD (C08A),A           ; _OP1EXPM
  7C3E  37             SCF                   
  7C3F  c9             RET                   

L06_7C40:      ; écrit en OP1 le nom d'une équation attachée : 3Fh, puis A ; vient de 00:3DA6
  7C40  21023f         LD HL,3F02            
  7C43  228ac0         LD (C08A),HL          ; _OP1EXPM
  7C46  328cc0         LD (C08C),A           ; _OP1M
  7C49  c9             RET                   

L06_7C4A:      ; 6 références
  7C4A  fdcb1cb6       RES 6,(IY+28)         
L06_7C4E:      ; vient de 00:2EC4
  7C4E  e61f           AND 1F                
  7C50  f5             PUSH AF               
  7C51  cdaa10         CALL 10AA             ; _OP1TOOP3
  7C54  3a5cd0         LD A,(D05C)           
  7C57  2a5dd0         LD HL,(D05D)          
  7C5A  f5             PUSH AF               
  7C5B  e5             PUSH HL               
  7C5C  af             XOR A                 
  7C5D  2196c0         LD HL,C096            ; adresse de _OP2EXPL
  7C60  cd9a2b         CALL 2B9A             
  7C63  cda62b         CALL 2BA6             
  7C66  cd7430         CALL 3074             
  7C69  af             XOR A                 
  7C6A  2193c0         LD HL,C093            ; adresse de _OP1EXT
  7C6D  cd9a2b         CALL 2B9A             
  7C70  cda62b         CALL 2BA6             
  7C73  e1             POP HL                
  7C74  f1             POP AF                
  7C75  cd4f41         CALL 414F             
  7C78  2a8bc0         LD HL,(C08B)          ; _OP1EXPL
  7C7B  e5             PUSH HL               
  7C7C  cde910         CALL 10E9             ; _OP3TOOP1
  7C7F  e1             POP HL                
  7C80  7d             LD A,L                
  7C81  fe3d           CP 3D                 
  7C83  2023           JR NZ,7CA8            
  7C85  7c             LD A,H                
  7C86  fe3d           CP 3D                 
  7C88  2008           JR NZ,7C92            
  7C8A  fdcb1c76       BIT 6,(IY+28)         
  7C8E  2815           JR Z,7CA5             
  7C90  f1             POP AF                
  7C91  c9             RET                   

L06_7C92:      ; vient de 06:7C88
  7C92  fe33           CP 33                 
  7C94  380f           JR C,7CA5             
  7C96  fe36           CP 36                 
  7C98  300b           JR NC,7CA5            
  7C9A  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  7C9D  fe05           CP 05                 
  7C9F  2004           JR NZ,7CA5            
  7CA1  f1             POP AF                
  7CA2  fe04           CP 04                 
  7CA4  c8             RET Z                 
L06_7CA5:      ; 11 références
  7CA5  c3a40e         JP 0EA4               

L06_7CA8:      ; vient de 06:7C83
  7CA8  fe3b           CP 3B                 
  7CAA  200d           JR NZ,7CB9            
  7CAC  f1             POP AF                
  7CAD  cd4c17         CALL 174C             
  7CB0  20f3           JR NZ,7CA5            
L06_7CB2:      ; vient de 06:7CCA, 06:7CCE, 06:7CD8
  7CB2  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  7CB5  bc             CP H                  
  7CB6  c8             RET Z                 
  7CB7  18ec           JR 7CA5               

L06_7CB9:      ; vient de 06:7CAA
  7CB9  d632           SUB 32                
  7CBB  38e8           JR C,7CA5             
  7CBD  2013           JR NZ,7CD2            
  7CBF  f1             POP AF                
  7CC0  fe08           CP 08                 
  7CC2  28e1           JR Z,7CA5             
  7CC4  fe09           CP 09                 
  7CC6  28dd           JR Z,7CA5             
  7CC8  fe0d           CP 0D                 
  7CCA  38e6           JR C,7CB2             
  7CCC  fe13           CP 13                 
  7CCE  30e2           JR NC,7CB2            
  7CD0  18d3           JR 7CA5               

L06_7CD2:      ; vient de 06:7CBD
  7CD2  fe09           CP 09                 
  7CD4  30cf           JR NC,7CA5            
  7CD6  67             LD H,A                
  7CD7  f1             POP AF                
  7CD8  18d8           JR 7CB2               

L06_7CDA:      ; installe le contexte 06:7CEFh : réglage de la tolérance ; vient de 00:3F68
  7CDA  21ef7c         LD HL,7CEF            
  7CDD  cdd907         CALL 07D9             
  7CE0  217f27         LD HL,277F            
  7CE3  cd0c4b         CALL 4B0C             
  7CE6  21ff7c         LD HL,7CFF            
  7CE9  2269d0         LD (D069),HL          
  7CEC  c3c65e         JP 5EC6               

; descripteur de contexte : 6 routines puis 1 octet
  7CEF  dw 2C1Eh        ; L00_2C1E
  7CF1  dw 2DC2h        ; L00_2DC2
  7CF3  dw 2C78h        ; L00_2C78
  7CF5  dw 2D0Eh        ; L00_2D0E
  7CF7  dw 2D14h        ; L00_2D14
  7CF9  dw 2C7Eh        ; L00_2C7E
  7CFB  db 0Ah

  7CFC  db FFh,00h,00h

  7CFF  db "!{'''I("

  7D05  db FFh

L06_7D06:      ; installe le contexte 06:7D18h : facteurs de zoom (ZOOM FACTORS) ; vient de 00:3F1A
  7D06  21187d         LD HL,7D18            
  7D09  cdd907         CALL 07D9             
  7D0C  211328         LD HL,2813            
  7D0F  cd0c4b         CALL 4B0C             
  7D12  21287d         LD HL,7D28            
  7D15  c3b45e         JP 5EB4               

; descripteur de contexte : 6 routines puis 1 octet
  7D18  dw 2C1Eh        ; L00_2C1E
  7D1A  dw 2DC2h        ; L00_2DC2
  7D1C  dw 2C78h        ; L00_2C78
  7D1E  dw 2D0Eh        ; L00_2D0E
  7D20  dw 2D14h        ; L00_2D14
  7D22  dw 2C7Eh        ; L00_2C7E
  7D24  db 0Ah

  7D25  db FFh,00h,00h,1Eh,D5h,27h,1Fh,F2h,27h

  7D2E  ds 722, FFh            ; remplissage

