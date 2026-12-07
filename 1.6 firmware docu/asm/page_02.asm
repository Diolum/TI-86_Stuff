; TI-86, ROM prototype 1.6 avec chargeur flash : page 02 (fichier 08000 a 0BFFF)
; adresses CPU : 4000h à 7FFFh quand le port 5 vaut 02h
; code atteint par le parcours, code non atteint (marqué), et données typées : chaque octet de la page est classé

L02_4000:      ; 6 références
  4000  cd8639         CALL 3986             
L02_4003:      ; vient de 00:3A16, 02:53B3, 02:733C, 02:794B
  4003  cd0640         CALL 4006             
L02_4006:      ; vient de 02:4003
  4006  cdaa10         CALL 10AA             ; _OP1TOOP3
  4009  cddb21         CALL 21DB             
  400C  f7             RST 30                
  400D  cda210         CALL 10A2             ; _OP3TOOP2
  4010  182b           JR 403D               

L02_4012:      ; vient de 00:3A1C, 02:5A54
  4012  cd9c22         CALL 229C             
L02_4015:      ; 6 références
  4015  cd4f22         CALL 224F             
  4018  cd8723         CALL 2387             
  401B  ef             RST 28                
  401C  cd9c45         CALL 459C             
  401F  cdc822         CALL 22C8             
  4022  cf             RST 08                
  4023  cd9f45         CALL 459F             
  4026  cd3214         CALL 1432             
  4029  f7             RST 30                
  402A  cd4414         CALL 1444             
  402D  cd8223         CALL 2382             
  4030  ef             RST 28                
  4031  cdd621         CALL 21D6             
  4034  cd8c39         CALL 398C             ; _FPSUB
  4037  cdf021         CALL 21F0             
L02_403A:      ; vient de 02:4450
  403A  cd9010         CALL 1090             ; _OP4TOOP2
L02_403D:      ; vient de 02:4010, 02:4096
  403D  c3f10f         JP 0FF1               

L02_4040:      ; vient de 02:446F, 02:59C6, 02:76DF
  4040  cda511         CALL 11A5             ; _OP3SET1
  4043  cd4522         CALL 2245             
  4046  af             XOR A                 
  4047  32a2c0         LD (C0A2),A           ; _OP3M
  404A  cd4522         CALL 2245             
L02_404D:      ; vient de 00:3A28, 02:54F9, 02:7365, 02:77B4, 02:7CA8
  404D  cda645         CALL 45A6             
  4050  d5             PUSH DE               
  4051  cd9c45         CALL 459C             
  4054  cd4f22         CALL 224F             
  4057  cd3214         CALL 1432             
  405A  cd9f45         CALL 459F             
  405D  cd4f23         CALL 234F             
  4060  cd8c39         CALL 398C             ; _FPSUB
  4063  cda023         CALL 23A0             
  4066  cda210         CALL 10A2             ; _OP3TOOP2
  4069  cd8723         CALL 2387             
  406C  ef             RST 28                
  406D  cdd623         CALL 23D6             
  4070  cd3214         CALL 1432             
  4073  cd9f45         CALL 459F             
  4076  cd8223         CALL 2382             
  4079  f7             RST 30                
  407A  cdd623         CALL 23D6             
  407D  cde910         CALL 10E9             ; _OP3TOOP1
  4080  cdc540         CALL 40C5             
  4083  d1             POP DE                
  4084  cda340         CALL 40A3             
  4087  cdaa10         CALL 10AA             ; _OP1TOOP3
  408A  cdd621         CALL 21D6             
  408D  cdf321         CALL 21F3             
  4090  cddb21         CALL 21DB             
  4093  cd5045         CALL 4550             
  4096  18a5           JR 403D               

L02_4098:      ; 12 références
  4098  cda645         CALL 45A6             
  409B  d5             PUSH DE               
  409C  cdc240         CALL 40C2             
  409F  cd9239         CALL 3992             ; _SQROOT
  40A2  d1             POP DE                
L02_40A3:      ; vient de 02:4084
  40A3  cb7a           BIT 7,D               
  40A5  2812           JR Z,40B9             
  40A7  cbba           RES 7,D               
L02_40A9:      ; vient de 02:40B5
  40A9  cd0917         CALL 1709             
  40AC  da2112         JP C,1221             ; _OP1SET0
L02_40AF:      ; vient de 02:40C0
  40AF  228ac0         LD (C08A),HL          ; _OP1EXPM
  40B2  c9             RET                   

L02_40B3:      ; vient de 02:45B9, 02:45C1
  40B3  cb7a           BIT 7,D               
  40B5  28f2           JR Z,40A9             
  40B7  cbba           RES 7,D               
L02_40B9:      ; vient de 02:40A5
  40B9  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  40BC  19             ADD HL,DE             
  40BD  da900e         JP C,0E90             
  40C0  18ed           JR 40AF               

L02_40C2:      ; OP1 = OP1² + OP2² ; 6 références
  40C2  cd8710         CALL 1087             ; _OP2TOOP4
L02_40C5:      ; vient de 02:4080
  40C5  cd9839         CALL 3998             ; _FPSQUARE
  40C8  cd4414         CALL 1444             
  40CB  cd9839         CALL 3998             ; _FPSQUARE
L02_40CE:      ; vient de 02:4235
  40CE  cd9010         CALL 1090             ; _OP4TOOP2
  40D1  f7             RST 30                
  40D2  c9             RET                   

L02_40D3:      ; vient de 00:3A3A, 02:5A46
  40D3  cd1611         CALL 1116             ; _OP1TOOP5
  40D6  cd0611         CALL 1106             ; _OP2TOOP6
  40D9  cd9840         CALL 4098             
  40DC  cdb210         CALL 10B2             ; _OP5TOOP2
  40DF  af             XOR A                 
  40E0  3294c0         LD (C094),A           ; _OP2
  40E3  f7             RST 30                
  40E4  cd9e39         CALL 399E             ; _TIMESPT5
  40E7  cd9239         CALL 3992             ; _SQROOT
  40EA  cd6014         CALL 1460             
  40ED  2003           JR NZ,40F2            
  40EF  cf             RST 08                
  40F0  1824           JR 4116               

L02_40F2:      ; vient de 02:40ED
  40F2  cd7e10         CALL 107E             ; _OP1TOOP4
  40F5  cd6117         CALL 1761             
  40F8  cf             RST 08                
  40F9  cdda10         CALL 10DA             ; _OP6TOOP1
  40FC  cda439         CALL 39A4             ; _FPDIV
  40FF  cd9010         CALL 1090             ; _OP4TOOP2
  4102  3ab5c0         LD A,(C0B5)           ; _OP5
  4105  e680           AND 80                
  4107  280a           JR Z,4113             
  4109  3ac0c0         LD A,(C0C0)           ; _OP6
  410C  e680           AND 80                
  410E  c48639         CALL NZ,3986          
  4111  1803           JR 4116               

L02_4113:      ; vient de 02:4107
  4113  cd4914         CALL 1449             
L02_4116:      ; vient de 02:40F0, 02:4111, 02:4168
  4116  c3f10f         JP 0FF1               

L02_4119:      ; vient de 02:596B
  4119  cd2945         CALL 4529             
  411C  3e80           LD A,80               
  411E  180c           JR 412C               

L02_4120:      ; vient de 02:598C
  4120  cd2945         CALL 4529             
  4123  3e51           LD A,51               
  4125  1805           JR 412C               

L02_4127:      ; vient de 02:5906
  4127  af             XOR A                 
  4128  1802           JR 412C               

L02_412A:      ; vient de 02:592B
  412A  3e01           LD A,01               
L02_412C:      ; vient de 02:411E, 02:4125, 02:4128
  412C  32d7c0         LD (C0D7),A           
  412F  cd0611         CALL 1106             ; _OP2TOOP6
  4132  cdaa39         CALL 39AA             
  4135  cd2d14         CALL 142D             
  4138  cd4a22         CALL 224A             
  413B  cdb039         CALL 39B0             
  413E  cdc721         CALL 21C7             
  4141  3ad7c0         LD A,(C0D7)           
  4144  e601           AND 01                
  4146  2806           JR Z,414E             
  4148  cd2014         CALL 1420             
  414B  cd8e3d         CALL 3D8E             
L02_414E:      ; vient de 02:4146
  414E  cd3714         CALL 1437             
  4151  ef             RST 28                
  4152  cd2814         CALL 1428             
  4155  cdd210         CALL 10D2             ; _OP6TOOP2
  4158  ef             RST 28                
  4159  cdb210         CALL 10B2             ; _OP5TOOP2
  415C  3ad7c0         LD A,(C0D7)           
  415F  b7             OR A                  
  4160  f2f10f         JP P,0FF1             
  4163  e601           AND 01                
L02_4165:      ; vient de 02:42E5
  4165  cc3045         CALL Z,4530           
  4168  18ac           JR 4116               

L02_416A:      ; vient de 02:59AC
  416A  cd2945         CALL 4529             
  416D  3e80           LD A,80               
  416F  1801           JR 4172               

L02_4171:      ; vient de 02:594B
  4171  af             XOR A                 
L02_4172:      ; vient de 02:416F
  4172  32d7c0         LD (C0D7),A           
  4175  2a95c0         LD HL,(C095)          ; _OP2EXPM
  4178  cd6816         CALL 1668             
  417B  3820           JR C,419D             
  417D  200e           JR NZ,418D            
  417F  7d             LD A,L                
  4180  fe03           CP 03                 
  4182  3819           JR C,419D             
  4184  2007           JR NZ,418D            
  4186  3a97c0         LD A,(C097)           ; _OP2M
  4189  fe11           CP 11                 
  418B  3810           JR C,419D             
L02_418D:      ; vient de 02:417D, 02:4184
  418D  cd2112         CALL 1221             ; _OP1SET0
  4190  cde515         CALL 15E5             
  4193  f5             PUSH AF               
  4194  cdef11         CALL 11EF             ; _OP2SET1
  4197  f1             POP AF                
  4198  3294c0         LD (C094),A           ; _OP2
  419B  1829           JR 41C6               

L02_419D:      ; vient de 02:417B, 02:4182, 02:418B
  419D  cd0611         CALL 1106             ; _OP2TOOP6
  41A0  cdaa39         CALL 39AA             
  41A3  cd4a22         CALL 224A             
  41A6  ef             RST 28                
  41A7  cd2d14         CALL 142D             
  41AA  cdb039         CALL 39B0             
  41AD  cd1611         CALL 1116             ; _OP1TOOP5
  41B0  ef             RST 28                
  41B1  cd2814         CALL 1428             
  41B4  cdd621         CALL 21D6             
  41B7  cdc240         CALL 40C2             
  41BA  cdaa10         CALL 10AA             ; _OP1TOOP3
  41BD  cdda10         CALL 10DA             ; _OP6TOOP1
  41C0  cdb210         CALL 10B2             ; _OP5TOOP2
  41C3  cd5045         CALL 4550             
L02_41C6:      ; vient de 02:419B, 02:4421
  41C6  3ad7c0         LD A,(C0D7)           
  41C9  b7             OR A                  
  41CA  fc3045         CALL M,4530           
  41CD  c3f10f         JP 0FF1               

L02_41D0:      ; vient de 02:597C
  41D0  cd2945         CALL 4529             
  41D3  3e80           LD A,80               
  41D5  1809           JR 41E0               

L02_41D7:      ; vient de 00:3A40, 02:599C
  41D7  3e81           LD A,81               
  41D9  1805           JR 41E0               

L02_41DB:      ; vient de 00:3A46, 02:593B
  41DB  3e01           LD A,01               
  41DD  1801           JR 41E0               

L02_41DF:      ; vient de 00:3A4C, 02:591B
  41DF  af             XOR A                 
L02_41E0:      ; vient de 02:41D5, 02:41D9, 02:41DD
  41E0  32d7c0         LD (C0D7),A           
  41E3  cd9c22         CALL 229C             
  41E6  cd6417         CALL 1764             
  41E9  cdfb42         CALL 42FB             
  41EC  cd1611         CALL 1116             ; _OP1TOOP5
  41EF  cd7823         CALL 2378             
  41F2  cdb639         CALL 39B6             ; _MINUS1
  41F5  cdfb42         CALL 42FB             
  41F8  cdb210         CALL 10B2             ; _OP5TOOP2
  41FB  f7             RST 30                
  41FC  cd4f23         CALL 234F             
  41FF  cde515         CALL 15E5             
  4202  ef             RST 28                
  4203  cd1611         CALL 1116             ; _OP1TOOP5
  4206  cdef11         CALL 11EF             ; _OP2SET1
  4209  11c0c0         LD DE,C0C0            ; adresse de _OP6
  420C  cd7b23         CALL 237B             
  420F  3ac2c0         LD A,(C0C2)           ; _OP6EXPL
  4212  fefc           CP FC                 
  4214  380d           JR C,4223             
  4216  3ac3c0         LD A,(C0C3)           ; _OP6M
  4219  b7             OR A                  
  421A  2807           JR Z,4223             
  421C  cdd210         CALL 10D2             ; _OP6TOOP2
  421F  af             XOR A                 
  4220  3294c0         LD (C094),A           ; _OP2
L02_4223:      ; vient de 02:4214, 02:421A
  4223  cd8710         CALL 1087             ; _OP2TOOP4
  4226  f7             RST 30                
  4227  cd0e11         CALL 110E             ; _OP1TOOP6
  422A  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  422D  110efc         LD DE,FC0E            
  4230  b7             OR A                  
  4231  ed52           SBC HL,DE             
  4233  3021           JR NC,4256            
  4235  cdce40         CALL 40CE             
  4238  cdb210         CALL 10B2             ; _OP5TOOP2
  423B  ef             RST 28                
  423C  cd1611         CALL 1116             ; _OP1TOOP5
  423F  cddf10         CALL 10DF             ; _OP4TOOP1
  4242  cdb639         CALL 39B6             ; _MINUS1
  4245  cd4414         CALL 1444             
  4248  cd6417         CALL 1764             
  424B  cd9010         CALL 1090             ; _OP4TOOP2
  424E  ef             RST 28                
  424F  cdb210         CALL 10B2             ; _OP5TOOP2
  4252  f7             RST 30                
  4253  cd9239         CALL 3992             ; _SQROOT
L02_4256:      ; vient de 02:4233
  4256  cd6014         CALL 1460             
  4259  201a           JR NZ,4275            
  425B  cdf321         CALL 21F3             
  425E  cd0e11         CALL 110E             ; _OP1TOOP6
  4261  cddb21         CALL 21DB             
  4264  3ad7c0         LD A,(C0D7)           
  4267  e601           AND 01                
  4269  2805           JR Z,4270             
  426B  cdbc39         CALL 39BC             
  426E  1869           JR 42D9               

L02_4270:      ; vient de 02:4269
  4270  cdc239         CALL 39C2             
  4273  1864           JR 42D9               

L02_4275:      ; vient de 02:4259
  4275  cd4f23         CALL 234F             
  4278  cd4f22         CALL 224F             
  427B  cdd915         CALL 15D9             
  427E  2017           JR NZ,4297            
  4280  cd6514         CALL 1465             
  4283  2012           JR NZ,4297            
  4285  cd8723         CALL 2387             
  4288  cd6014         CALL 1460             
  428B  280a           JR Z,4297             
  428D  cddf15         CALL 15DF             
  4290  2005           JR NZ,4297            
  4292  3e80           LD A,80               
  4294  3294c0         LD (C094),A           ; _OP2
L02_4297:      ; vient de 02:427E, 02:4283, 02:428B, 02:4290
  4297  cd5423         CALL 2354             
  429A  3a94c0         LD A,(C094)           ; _OP2
  429D  3289c0         LD (C089),A           ; _OP1
  42A0  cda023         CALL 23A0             
  42A3  cdc839         CALL 39C8             ; _ASINH
  42A6  cdd210         CALL 10D2             ; _OP6TOOP2
  42A9  cd0e11         CALL 110E             ; _OP1TOOP6
  42AC  cd8723         CALL 2387             
  42AF  cda439         CALL 39A4             ; _FPDIV
  42B2  cd7e10         CALL 107E             ; _OP1TOOP4
  42B5  cde321         CALL 21E3             
  42B8  cdf321         CALL 21F3             
  42BB  cda439         CALL 39A4             ; _FPDIV
  42BE  cf             RST 08                
  42BF  cddf10         CALL 10DF             ; _OP4TOOP1
  42C2  3ad7c0         LD A,(C0D7)           
  42C5  e601           AND 01                
  42C7  280b           JR Z,42D4             
  42C9  cd4914         CALL 1449             
  42CC  3ac0c0         LD A,(C0C0)           ; _OP6
  42CF  ee80           XOR 80                
  42D1  32c0c0         LD (C0C0),A           ; _OP6
L02_42D4:      ; vient de 02:42C7
  42D4  1600           LD D,00               
  42D6  cdce39         CALL 39CE             
L02_42D9:      ; vient de 02:426E, 02:4273
  42D9  cdd210         CALL 10D2             ; _OP6TOOP2
  42DC  3ad7c0         LD A,(C0D7)           
  42DF  b7             OR A                  
  42E0  f2f10f         JP P,0FF1             
  42E3  e601           AND 01                
  42E5  ca6541         JP Z,4165             
  42E8  cd4914         CALL 1449             
  42EB  cddf15         CALL 15DF             
  42EE  2006           JR NZ,42F6            
  42F0  cd6014         CALL 1460             
  42F3  c4d439         CALL NZ,39D4          
L02_42F6:      ; vient de 02:42EE
  42F6  cdea15         CALL 15EA             
  42F9  1846           JR 4341               

L02_42FB:      ; vient de 02:41E9, 02:41F5
  42FB  cd4f23         CALL 234F             
  42FE  cd4f22         CALL 224F             
  4301  cd9840         CALL 4098             
  4304  cd6014         CALL 1460             
  4307  caf321         JP Z,21F3             
  430A  cdd621         CALL 21D6             
  430D  cdea15         CALL 15EA             
  4310  cde515         CALL 15E5             
  4313  f7             RST 30                
  4314  cd7e10         CALL 107E             ; _OP1TOOP4
  4317  cd5423         CALL 2354             
  431A  cd9e39         CALL 399E             ; _TIMESPT5
  431D  cd9010         CALL 1090             ; _OP4TOOP2
  4320  cda439         CALL 39A4             ; _FPDIV
  4323  c3ea15         JP 15EA               

L02_4326:      ; vient de 00:3A52, 02:4520, 02:58DA
  4326  cd0611         CALL 1106             ; _OP2TOOP6
  4329  cd4f22         CALL 224F             
  432C  cd9840         CALL 4098             
  432F  cdda39         CALL 39DA             ; _LNX
  4332  cd2d14         CALL 142D             
  4335  cdd621         CALL 21D6             
  4338  1600           LD D,00               
  433A  cdce39         CALL 39CE             
L02_433D:      ; vient de 02:4361
  433D  cf             RST 08                
  433E  cdda10         CALL 10DA             ; _OP6TOOP1
L02_4341:      ; vient de 02:42F9
  4341  c3f10f         JP 0FF1               

L02_4344:      ; vient de 00:3A58, 02:58BA
  4344  cd0611         CALL 1106             ; _OP2TOOP6
  4347  cd4f22         CALL 224F             
  434A  cd9840         CALL 4098             
  434D  cde039         CALL 39E0             ; _LOGX
  4350  cd2d14         CALL 142D             
  4353  cdd621         CALL 21D6             
  4356  1600           LD D,00               
  4358  cdce39         CALL 39CE             
  435B  3e03           LD A,03               
  435D  cdfd14         CALL 14FD             
  4360  ef             RST 28                
  4361  18da           JR 433D               

L02_4363:      ; vient de 00:3A5E, 02:59BC
  4363  cd2945         CALL 4529             
  4366  3e80           LD A,80               
  4368  1801           JR 436B               

L02_436A:      ; vient de 02:595B
  436A  af             XOR A                 
L02_436B:      ; vient de 02:4368
  436B  32d7c0         LD (C0D7),A           
  436E  cd9c22         CALL 229C             
  4371  cd6014         CALL 1460             
  4374  2017           JR NZ,438D            
  4376  cdc711         CALL 11C7             ; _op1set1
  4379  cd8e3d         CALL 3D8E             
  437C  cd1910         CALL 1019             
  437F  380c           JR C,438D             
  4381  280a           JR Z,438D             
  4383  3e04           LD A,04               
  4385  cdf814         CALL 14F8             
  4388  cd8e3d         CALL 3D8E             
  438B  1831           JR 43BE               

L02_438D:      ; vient de 02:4374, 02:437F, 02:4381
  438D  cd5423         CALL 2354             
  4390  cde639         CALL 39E6             
  4393  ef             RST 28                
  4394  cd7e10         CALL 107E             ; _OP1TOOP4
  4397  cd7823         CALL 2378             
  439A  cd9839         CALL 3998             ; _FPSQUARE
  439D  cd9010         CALL 1090             ; _OP4TOOP2
  43A0  cd5c17         CALL 175C             
  43A3  cd7e10         CALL 107E             ; _OP1TOOP4
  43A6  cd7823         CALL 2378             
  43A9  cdea15         CALL 15EA             
  43AC  f5             PUSH AF               
  43AD  cd6117         CALL 1761             
  43B0  cd9010         CALL 1090             ; _OP4TOOP2
  43B3  1600           LD D,00               
  43B5  cdce39         CALL 39CE             
  43B8  f1             POP AF                
  43B9  e680           AND 80                
  43BB  c48e3d         CALL NZ,3D8E          
L02_43BE:      ; vient de 02:438B
  43BE  cd4f22         CALL 224F             
  43C1  cd8723         CALL 2387             
  43C4  cd7023         CALL 2370             
  43C7  cdc240         CALL 40C2             
  43CA  cd6417         CALL 1764             
  43CD  cd7e10         CALL 107E             ; _OP1TOOP4
  43D0  cd7823         CALL 2378             
  43D3  cd6117         CALL 1761             
  43D6  cd9010         CALL 1090             ; _OP4TOOP2
  43D9  cda439         CALL 39A4             ; _FPDIV
  43DC  cd7e10         CALL 107E             ; _OP1TOOP4
  43DF  cf             RST 08                
  43E0  cdc711         CALL 11C7             ; _op1set1
  43E3  cdff15         CALL 15FF             
  43E6  cd1310         CALL 1013             
  43E9  3808           JR C,43F3             
  43EB  cddf10         CALL 10DF             ; _OP4TOOP1
  43EE  cdec39         CALL 39EC             ; _ATANH
  43F1  1821           JR 4414               

L02_43F3:      ; vient de 02:43E9
  43F3  cd7823         CALL 2378             
  43F6  cde639         CALL 39E6             
  43F9  cd1611         CALL 1116             ; _OP1TOOP5
  43FC  cd8723         CALL 2387             
  43FF  cd9840         CALL 4098             
  4402  cd2814         CALL 1428             
  4405  cd8223         CALL 2382             
  4408  cd9840         CALL 4098             
  440B  cdb210         CALL 10B2             ; _OP5TOOP2
  440E  cda439         CALL 39A4             ; _FPDIV
  4411  cdda39         CALL 39DA             ; _LNX
L02_4414:      ; vient de 02:43F1
  4414  cf             RST 08                
  4415  cddb21         CALL 21DB             
  4418  cdda11         CALL 11DA             ; _OP3SET2
  441B  cd5045         CALL 4550             
  441E  cdf021         CALL 21F0             
  4421  c3c641         JP 41C6               

L02_4424:      ; vient de 02:58CA
  4424  cd8710         CALL 1087             ; _OP2TOOP4
  4427  3e03           LD A,03               
  4429  cdfd14         CALL 14FD             
  442C  cda439         CALL 39A4             ; _FPDIV
  442F  cd4414         CALL 1444             
  4432  cda439         CALL 39A4             ; _FPDIV
  4435  cf             RST 08                
  4436  cddf10         CALL 10DF             ; _OP4TOOP1
L02_4439:      ; vient de 02:4526, 02:58EA
  4439  cd0611         CALL 1106             ; _OP2TOOP6
  443C  cdf239         CALL 39F2             ; _ETOX
  443F  cd2d14         CALL 142D             
  4442  cdaa39         CALL 39AA             
  4445  cd1b14         CALL 141B             
  4448  ef             RST 28                
  4449  cd7e10         CALL 107E             ; _OP1TOOP4
  444C  cdda10         CALL 10DA             ; _OP6TOOP1
  444F  ef             RST 28                
  4450  c33a40         JP 403A               

L02_4453:      ; vient de 00:3A64
  4453  f1             POP AF                
  4454  cd5423         CALL 2354             
  4457  fdcb1446       BIT 0,(IY+20)         
  445B  c4f839         CALL NZ,39F8          ; _FPRECIP
  445E  cd1c12         CALL 121C             ; _OP2SET0
  4461  cd9623         CALL 2396             
  4464  180c           JR 4472               

  4466  cdb322         CALL 22B3             
  4469  cd5b14         CALL 145B             
  446C  ca1045         JP Z,4510             
  446F  cd4040         CALL 4040             
L02_4472:      ; vient de 02:4464
  4472  cd6514         CALL 1465             
  4475  c20145         JP NZ,4501            
  4478  cd6014         CALL 1460             
  447B  ca0145         JP Z,4501             
  447E  cd7c14         CALL 147C             
  4481  207e           JR NZ,4501            
  4483  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  4486  1102fc         LD DE,FC02            
  4489  cd0701         CALL 0107             
  448C  301c           JR NC,44AA            
  448E  cddf15         CALL 15DF             
  4491  2017           JR NZ,44AA            
  4493  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  4496  b7             OR A                  
  4497  3a8cc0         LD A,(C08C)           ; _OP1M
  449A  cc4812         CALL Z,1248           
  449D  f5             PUSH AF               
  449E  cd7523         CALL 2375             
  44A1  11b5c0         LD DE,C0B5            ; adresse de _OP5
  44A4  cde621         CALL 21E6             
  44A7  f1             POP AF                
  44A8  1850           JR 44FA               

L02_44AA:      ; vient de 02:448C, 02:4491
  44AA  cd7d11         CALL 117D             ; _OP2TOOP3
  44AD  cd7023         CALL 2370             
  44B0  cd6514         CALL 1465             
  44B3  2049           JR NZ,44FE            
  44B5  cdbd23         CALL 23BD             
  44B8  cdb811         CALL 11B8             ; _OP2SET4
  44BB  cd326c         CALL 6C32             
  44BE  cdaa10         CALL 10AA             ; _OP1TOOP3
  44C1  cd2112         CALL 1221             ; _OP1SET0
  44C4  cdef11         CALL 11EF             ; _OP2SET1
  44C7  cd9c22         CALL 229C             
  44CA  cde910         CALL 10E9             ; _OP3TOOP1
  44CD  cd1c12         CALL 121C             ; _OP2SET0
  44D0  cd0145         CALL 4501             
  44D3  cd9c22         CALL 229C             
  44D6  cd8723         CALL 2387             
  44D9  cd1d23         CALL 231D             
  44DC  cdfe39         CALL 39FE             ; _YTOX
  44DF  cdaa10         CALL 10AA             ; _OP1TOOP3
  44E2  cde321         CALL 21E3             
  44E5  cd3c45         CALL 453C             
  44E8  cdf021         CALL 21F0             
  44EB  c3f10f         JP 0FF1               

L02_44EE:      ; vient de 02:44FB
  44EE  27             DAA                   
  44EF  f5             PUSH AF               
  44F0  21b5c0         LD HL,C0B5            ; adresse de _OP5
  44F3  cd9f22         CALL 229F             
  44F6  cd1540         CALL 4015             
  44F9  f1             POP AF                
L02_44FA:      ; vient de 02:44A8
  44FA  3d             DEC A                 
  44FB  20f1           JR NZ,44EE            
  44FD  c9             RET                   

L02_44FE:      ; vient de 02:44B3
  44FE  cda210         CALL 10A2             ; _OP3TOOP2
L02_4501:      ; vient de 02:4475, 02:447B, 02:4481, 02:44D0
  4501  cdaa10         CALL 10AA             ; _OP1TOOP3
  4504  cdb322         CALL 22B3             
  4507  cd5b14         CALL 145B             
  450A  2014           JR NZ,4520            
  450C  3aa2c0         LD A,(C0A2)           ; _OP3M
  450F  b7             OR A                  
L02_4510:      ; vient de 02:446C
  4510  ca9c0e         JP Z,0E9C             
  4513  3a9fc0         LD A,(C09F)           ; _OP3
  4516  b7             OR A                  
  4517  fa9c0e         JP M,0E9C             
  451A  cdf021         CALL 21F0             
  451D  c3eb0f         JP 0FEB               

L02_4520:      ; vient de 02:450A
  4520  cd2643         CALL 4326             
  4523  cd1540         CALL 4015             
  4526  c33944         JP 4439               

L02_4529:      ; vient de 02:4119, 02:4120, 02:416A, 02:41D0, 02:4363
  4529  cd4914         CALL 1449             
  452C  cd8e3d         CALL 3D8E             
  452F  c9             RET                   

L02_4530:      ; vient de 02:4165, 02:41CA
  4530  cd8e3d         CALL 3D8E             
  4533  c34914         JP 1449               

L02_4536:      ; vient de 00:3A6A, 02:5AFD, 02:74A1, 02:7A22
  4536  cdd439         CALL 39D4             
L02_4539:      ; vient de 02:454E
  4539  c3f10f         JP 0FF1               

L02_453C:      ; vient de 00:3A70, 02:44E5
  453C  cd8710         CALL 1087             ; _OP2TOOP4
  453F  cda210         CALL 10A2             ; _OP3TOOP2
  4542  ef             RST 28                
  4543  cd4414         CALL 1444             
  4546  ef             RST 28                
L02_4547:      ; vient de 02:455F
  4547  cd7d11         CALL 117D             ; _OP2TOOP3
  454A  cf             RST 08                
  454B  cddf10         CALL 10DF             ; _OP4TOOP1
  454E  18e9           JR 4539               

L02_4550:      ; vient de 00:3A76, 02:4093, 02:41C3, 02:441B
  4550  cd8710         CALL 1087             ; _OP2TOOP4
  4553  cda210         CALL 10A2             ; _OP3TOOP2
  4556  cda439         CALL 39A4             ; _FPDIV
  4559  cd4414         CALL 1444             
  455C  cda439         CALL 39A4             ; _FPDIV
  455F  18e6           JR 4547               

L02_4561:      ; vient de 02:5AC3
  4561  cd7d11         CALL 117D             ; _OP2TOOP3
  4564  cf             RST 08                
  4565  cd043a         CALL 3A04             ; _FRAC
  4568  cd5c17         CALL 175C             
  456B  cd3f14         CALL 143F             
  456E  cf             RST 08                
  456F  cd043a         CALL 3A04             ; _FRAC
  4572  cd5c17         CALL 175C             
  4575  cf             RST 08                
  4576  cde910         CALL 10E9             ; _OP3TOOP1
  4579  181e           JR 4599               

L02_457B:      ; vient de 02:5AD9
  457B  cd043a         CALL 3A04             ; _FRAC
  457E  cd4914         CALL 1449             
  4581  cd043a         CALL 3A04             ; _FRAC
  4584  cd4914         CALL 1449             
  4587  1810           JR 4599               

L02_4589:      ; vient de 02:5AEB
  4589  cd8710         CALL 1087             ; _OP2TOOP4
  458C  cd0a3a         CALL 3A0A             ; _INTGR
  458F  cd4414         CALL 1444             
  4592  cd0a3a         CALL 3A0A             ; _INTGR
  4595  cf             RST 08                
  4596  cddf10         CALL 10DF             ; _OP4TOOP1
L02_4599:      ; vient de 02:4579, 02:4587
  4599  c3f10f         JP 0FF1               

L02_459C:      ; vient de 02:401C, 02:4051
  459C  cd7e10         CALL 107E             ; _OP1TOOP4
L02_459F:      ; vient de 02:4023, 02:405A, 02:4073
  459F  cd7823         CALL 2378             
  45A2  ef             RST 28                
  45A3  c37d11         JP 117D               ; _OP2TOOP3

L02_45A6:      ; vient de 02:404D, 02:4098
  45A6  cd0017         CALL 1700             
  45A9  eb             EX DE,HL              
  45AA  3803           JR C,45AF             
  45AC  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
L02_45AF:      ; vient de 02:45AA
  45AF  cd6816         CALL 1668             
  45B2  3815           JR C,45C9             
  45B4  d6fc           SUB FC                
  45B6  67             LD H,A                
L02_45B7:      ; vient de 02:45D2
  45B7  e5             PUSH HL               
  45B8  eb             EX DE,HL              
  45B9  cdb340         CALL 40B3             
  45BC  cd4914         CALL 1449             
  45BF  d1             POP DE                
  45C0  d5             PUSH DE               
  45C1  cdb340         CALL 40B3             
  45C4  cd4914         CALL 1449             
  45C7  d1             POP DE                
  45C8  c9             RET                   

L02_45C9:      ; vient de 02:45B2
  45C9  1100fc         LD DE,FC00            
  45CC  eb             EX DE,HL              
  45CD  b7             OR A                  
  45CE  ed52           SBC HL,DE             
  45D0  cbfc           SET 7,H               
  45D2  18e3           JR 45B7               

L02_45D4:      ; vient de 00:3950
  45D4  cdad49         CALL 49AD             
  45D7  f5             PUSH AF               
  45D8  fea1           CP A1                 
  45DA  201a           JR NZ,45F6            
  45DC  cdb247         CALL 47B2             
  45DF  cdf145         CALL 45F1             
  45E2  cdea4b         CALL 4BEA             
  45E5  f1             POP AF                
  45E6  f5             PUSH AF               
  45E7  cdf145         CALL 45F1             
  45EA  f1             POP AF                
  45EB  c8             RET Z                 
  45EC  cde64b         CALL 4BE6             
  45EF  3ea1           LD A,A1               
L02_45F1:      ; vient de 02:45DF, 02:45E7, 02:481F, 02:4BA3
  45F1  cd8f58         CALL 588F             
  45F4  182c           JR 4622               

L02_45F6:      ; vient de 02:45DA
  45F6  f1             POP AF                
  45F7  f5             PUSH AF               
  45F8  cd8f58         CALL 588F             
  45FB  f1             POP AF                
  45FC  f5             PUSH AF               
  45FD  feab           CP AB                 
  45FF  2808           JR Z,4609             
  4601  fead           CP AD                 
  4603  2804           JR Z,4609             
  4605  feaf           CP AF                 
  4607  2005           JR NZ,460E            
L02_4609:      ; vient de 02:45FF, 02:4603
  4609  cdad46         CALL 46AD             
  460C  f1             POP AF                
  460D  f5             PUSH AF               
L02_460E:      ; vient de 02:4607
  460E  df             RST 18                
  460F  cdea4b         CALL 4BEA             
  4612  f1             POP AF                
  4613  200f           JR NZ,4624            
  4615  cdb247         CALL 47B2             
  4618  cd5a46         CALL 465A             
  461B  df             RST 18                
  461C  cdea4b         CALL 4BEA             
L02_461F:      ; vient de 02:4642, 02:48F6, 02:4A82
  461F  cdee46         CALL 46EE             
L02_4622:      ; vient de 02:45F4
  4622  df             RST 18                
  4623  c9             RET                   

L02_4624:      ; vient de 02:4613
  4624  f5             PUSH AF               
  4625  cd5a46         CALL 465A             
  4628  cd0c4c         CALL 4C0C             
  462B  df             RST 18                
  462C  df             RST 18                
  462D  cdea4b         CALL 4BEA             
  4630  f1             POP AF                
  4631  f5             PUSH AF               
  4632  cdee46         CALL 46EE             
  4635  cda621         CALL 21A6             
  4638  df             RST 18                
  4639  cd7a22         CALL 227A             
  463C  cde64b         CALL 4BE6             
  463F  cdb247         CALL 47B2             
  4642  cd1f46         CALL 461F             
  4645  f1             POP AF                
  4646  cd0048         CALL 4800             
  4649  df             RST 18                
  464A  cdea4b         CALL 4BEA             
  464D  cd7e49         CALL 497E             
  4650  cdee46         CALL 46EE             
  4653  3e60           LD A,60               
  4655  cd214d         CALL 4D21             
  4658  df             RST 18                
  4659  c9             RET                   

L02_465A:      ; vient de 02:4618, 02:4625
  465A  f5             PUSH AF               
  465B  cdee4b         CALL 4BEE             
  465E  f1             POP AF                
  465F  feaa           CP AA                 
  4661  201a           JR NZ,467D            
L02_4663:      ; vient de 02:4813
  4663  3eac           LD A,AC               
  4665  cd8f58         CALL 588F             
L02_4668:      ; vient de 02:4686, 02:4698, 02:480C, 02:4816, 02:482E
  4668  210d4d         LD HL,4D0D            
L02_466B:      ; vient de 02:46B0
  466B  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  466F  c8             RET Z                 
  4670  3a89c0         LD A,(C089)           ; _OP1
  4673  e601           AND 01                
  4675  c0             RET NZ                
  4676  e5             PUSH HL               
  4677  df             RST 18                
  4678  e1             POP HL                
  4679  e7             RST 20                
  467A  c3ee46         JP 46EE               

L02_467D:      ; vient de 02:4661
  467D  feac           CP AC                 
  467F  200d           JR NZ,468E            
L02_4681:      ; vient de 02:4809
  4681  3eaa           LD A,AA               
  4683  cd8f58         CALL 588F             
  4686  cd6846         CALL 4668             
L02_4689:      ; calcule ⁻ (jeton A1h, routine à 1 argument) ; vient de 02:46C6, 02:4861, 02:4AAB
  4689  3ea1           LD A,A1               
  468B  c38f58         JP 588F               

L02_468E:      ; vient de 02:467F
  468E  feae           CP AE                 
  4690  2014           JR NZ,46A6            
  4692  cd8f58         CALL 588F             
L02_4695:      ; vient de 02:4825
  4695  cd9a46         CALL 469A             
  4698  18ce           JR 4668               

L02_469A:      ; vient de 02:4695
  469A  cd7e49         CALL 497E             
L02_469D:      ; vient de 02:47A2, 02:47A8, 02:47AF, 02:47BB, 02:47ED
  469D  df             RST 18                
  469E  cdc711         CALL 11C7             ; _op1set1
L02_46A1:      ; calcule + (jeton 60h, routine à 2 arguments) ; 8 références
  46A1  3e60           LD A,60               
L02_46A3:      ; vient de 02:46F0
  46A3  c3214d         JP 4D21               

L02_46A6:      ; vient de 02:4690
  46A6  feab           CP AB                 
  46A8  2015           JR NZ,46BF            
L02_46AA:      ; vient de 02:46C3
  46AA  cdb246         CALL 46B2             
L02_46AD:      ; vient de 02:4609, 02:46D2, 02:483B, 02:485E, 02:7148
  46AD  21174d         LD HL,4D17            
  46B0  18b9           JR 466B               

L02_46B2:      ; vient de 02:46AA
  46B2  cdd547         CALL 47D5             
L02_46B5:      ; vient de 02:4727, 02:4741
  46B5  3ea0           LD A,A0               
  46B7  cd8f58         CALL 588F             
L02_46BA:      ; calcule ⁻¹ (jeton 49h, routine à 1 argument) ; 7 références
  46BA  3e49           LD A,49               
L02_46BC:      ; vient de 02:46F4, 02:470A, 02:4712
  46BC  c38f58         JP 588F               

L02_46BF:      ; vient de 02:46A8
  46BF  fead           CP AD                 
  46C1  2005           JR NZ,46C8            
  46C3  cdaa46         CALL 46AA             
L02_46C6:      ; vient de 02:4702
  46C6  18c1           JR 4689               

L02_46C8:      ; vient de 02:46C1
  46C8  feaf           CP AF                 
  46CA  2008           JR NZ,46D4            
  46CC  cda547         CALL 47A5             
  46CF  cdba46         CALL 46BA             
  46D2  18d9           JR 46AD               

L02_46D4:      ; vient de 02:46CA
  46D4  fea8           CP A8                 
  46D6  2005           JR NZ,46DD            
L02_46D8:      ; vient de 02:486B
  46D8  cde846         CALL 46E8             
  46DB  18dd           JR 46BA               

L02_46DD:      ; vient de 02:46D6
  46DD  fea6           CP A6                 
  46DF  28d9           JR Z,46BA             
  46E1  fea9           CP A9                 
  46E3  200d           JR NZ,46F2            
L02_46E5:      ; vient de 02:487E
  46E5  cd8f58         CALL 588F             
L02_46E8:      ; vient de 02:46D8, 02:4881
  46E8  df             RST 18                
  46E9  3e06           LD A,06               
  46EB  cdf814         CALL 14F8             
L02_46EE:      ; 12 références
  46EE  3e70           LD A,70               
  46F0  18b1           JR 46A3               

L02_46F2:      ; vient de 02:46E3
  46F2  fea7           CP A7                 
  46F4  28c6           JR Z,46BC             
  46F6  fe49           CP 49                 
  46F8  200a           JR NZ,4704            
  46FA  cd7e49         CALL 497E             
L02_46FD:      ; vient de 02:4877, 02:490D
  46FD  3e49           LD A,49               
  46FF  cd8f58         CALL 588F             
  4702  18c2           JR 46C6               

L02_4704:      ; vient de 02:46F8
  4704  feb0           CP B0                 
  4706  2004           JR NZ,470C            
L02_4708:      ; vient de 02:4718, 02:48A8
  4708  3eb2           LD A,B2               
  470A  18b0           JR 46BC               

L02_470C:      ; vient de 02:4706
  470C  feb2           CP B2                 
  470E  2004           JR NZ,4714            
L02_4710:      ; vient de 02:48BE
  4710  3eb0           LD A,B0               
  4712  18a8           JR 46BC               

L02_4714:      ; vient de 02:470E
  4714  feb4           CP B4                 
  4716  2008           JR NZ,4720            
  4718  cd0847         CALL 4708             
  471B  cd7e49         CALL 497E             
  471E  189a           JR 46BA               

L02_4720:      ; vient de 02:4716
  4720  feb1           CP B1                 
  4722  2006           JR NZ,472A            
  4724  cda547         CALL 47A5             
  4727  c3b546         JP 46B5               

L02_472A:      ; vient de 02:4722
  472A  feb3           CP B3                 
  472C  2016           JR NZ,4744            
  472E  fd7e07         LD A,(IY+7)           
  4731  f5             PUSH AF               
  4732  cdab47         CALL 47AB             
  4735  f1             POP AF                
  4736  f5             PUSH AF               
  4737  cde547         CALL 47E5             
  473A  cdbe47         CALL 47BE             
  473D  f1             POP AF                
  473E  cde547         CALL 47E5             
  4741  c3b546         JP 46B5               

L02_4744:      ; vient de 02:472C
  4744  feb5           CP B5                 
  4746  2006           JR NZ,474E            
  4748  cdd547         CALL 47D5             
  474B  c3ba46         JP 46BA               

L02_474E:      ; vient de 02:4746
  474E  fe4a           CP 4A                 
  4750  2006           JR NZ,4758            
L02_4752:      ; 7 références
  4752  df             RST 18                
  4753  cddf11         CALL 11DF             ; _OP1SET2
  4756  1896           JR 46EE               

L02_4758:      ; vient de 02:4750
  4758  fea0           CP A0                 
  475A  2009           JR NZ,4765            
  475C  cd8f58         CALL 588F             
  475F  cd5247         CALL 4752             
  4762  c3ba46         JP 46BA               

L02_4765:      ; vient de 02:475A
  4765  fea2           CP A2                 
  4767  c2d50e         JP NZ,0ED5            
  476A  cdd10f         CALL 0FD1             
  476D  2008           JR NZ,4777            
  476F  cd6014         CALL 1460             
  4772  2020           JR NZ,4794            
L02_4774:      ; vient de 02:4779, 02:478C
  4774  c39c0e         JP 0E9C               

L02_4777:      ; vient de 02:476D
  4777  e601           AND 01                
  4779  20f9           JR NZ,4774            
  477B  df             RST 18                
  477C  cd124c         CALL 4C12             
  477F  3ea2           LD A,A2               
  4781  cd8f58         CALL 588F             
  4784  3e14           LD A,14               
  4786  cd8f58         CALL 588F             
  4789  cd6014         CALL 1460             
  478C  28e6           JR Z,4774             
  478E  cdb247         CALL 47B2             
  4791  cdb621         CALL 21B6             
L02_4794:      ; vient de 02:4772
  4794  3eb6           LD A,B6               
  4796  c38f58         JP 588F               

L02_4799:      ; vient de 02:4858, 02:48CE
  4799  cd124c         CALL 4C12             
  479C  cd7e49         CALL 497E             
  479F  cdb247         CALL 47B2             
  47A2  c39d46         JP 469D               

L02_47A5:      ; vient de 02:46CC, 02:4724
  47A5  cd7e49         CALL 497E             
  47A8  c39d46         JP 469D               

L02_47AB:      ; vient de 02:4732, 02:47D9
  47AB  cd124c         CALL 4C12             
  47AE  df             RST 18                
  47AF  cd9d46         CALL 469D             
L02_47B2:      ; 19 références
  47B2  fdcb07a6       RES 4,(IY+7)          
  47B6  c9             RET                   

L02_47B7:      ; vient de 02:48DB
  47B7  cd124c         CALL 4C12             
  47BA  df             RST 18                
  47BB  cd9d46         CALL 469D             
L02_47BE:      ; vient de 02:473A
  47BE  cda621         CALL 21A6             
  47C1  df             RST 18                
  47C2  cde910         CALL 10E9             ; _OP3TOOP1
  47C5  cd9010         CALL 1090             ; _OP4TOOP2
  47C8  df             RST 18                
  47C9  cdc711         CALL 11C7             ; _op1set1
L02_47CC:      ; vient de 02:47FE
  47CC  cd3e4a         CALL 4A3E             
  47CF  cdb247         CALL 47B2             
  47D2  c3ee46         JP 46EE               

L02_47D5:      ; vient de 02:46B2, 02:4748
  47D5  fd7e07         LD A,(IY+7)           
  47D8  f5             PUSH AF               
  47D9  cdab47         CALL 47AB             
  47DC  f1             POP AF                
  47DD  f5             PUSH AF               
  47DE  cde547         CALL 47E5             
  47E1  cdf047         CALL 47F0             
  47E4  f1             POP AF                
L02_47E5:      ; vient de 02:4737, 02:473E, 02:47DE
  47E5  fd7707         LD (IY+7),A           
  47E8  c9             RET                   

L02_47E9:      ; vient de 02:483F, 02:48E5
  47E9  cd124c         CALL 4C12             
  47EC  df             RST 18                
  47ED  cd9d46         CALL 469D             
L02_47F0:      ; vient de 02:47E1
  47F0  cda621         CALL 21A6             
  47F3  df             RST 18                
  47F4  cdc711         CALL 11C7             ; _op1set1
  47F7  df             RST 18                
  47F8  cde910         CALL 10E9             ; _OP3TOOP1
  47FB  cd9010         CALL 1090             ; _OP4TOOP2
  47FE  18cc           JR 47CC               

L02_4800:      ; vient de 02:4646
  4800  f5             PUSH AF               
  4801  cdee4b         CALL 4BEE             
  4804  f1             POP AF                
  4805  feaa           CP AA                 
  4807  2006           JR NZ,480F            
  4809  cd8146         CALL 4681             
  480C  c36846         JP 4668               

L02_480F:      ; vient de 02:4807
  480F  feac           CP AC                 
  4811  2008           JR NZ,481B            
  4813  cd6346         CALL 4663             
  4816  cd6846         CALL 4668             
  4819  1846           JR 4861               

L02_481B:      ; vient de 02:4811
  481B  feae           CP AE                 
  481D  2015           JR NZ,4834            
  481F  cdf145         CALL 45F1             
  4822  cd0c4c         CALL 4C0C             
  4825  cd9546         CALL 4695             
  4828  cdb247         CALL 47B2             
  482B  cdee46         CALL 46EE             
  482E  cd6846         CALL 4668             
  4831  c35247         JP 4752               

L02_4834:      ; vient de 02:481D
  4834  feab           CP AB                 
  4836  2012           JR NZ,484A            
L02_4838:      ; vient de 02:484E
  4838  cd3e48         CALL 483E             
  483B  c3ad46         JP 46AD               

L02_483E:      ; vient de 02:4838
  483E  df             RST 18                
  483F  cde947         CALL 47E9             
L02_4842:      ; vient de 02:48D1
  4842  cd1b49         CALL 491B             
L02_4845:      ; calcule / (jeton 71h, routine à 2 arguments) ; vient de 02:493B, 02:4987, 02:4AF9, 02:4B97, 02:4CAB
  4845  3e71           LD A,71               
  4847  c3214d         JP 4D21               

L02_484A:      ; vient de 02:4836
  484A  fead           CP AD                 
  484C  2005           JR NZ,4853            
  484E  cd3848         CALL 4838             
  4851  180e           JR 4861               

L02_4853:      ; vient de 02:484C
  4853  feaf           CP AF                 
  4855  200d           JR NZ,4864            
  4857  df             RST 18                
  4858  cd9947         CALL 4799             
  485B  cde848         CALL 48E8             
  485E  cdad46         CALL 46AD             
L02_4861:      ; vient de 02:4819, 02:4851, 02:486E, 02:48C7
  4861  c38946         JP 4689               

L02_4864:      ; vient de 02:4855
  4864  fea8           CP A8                 
  4866  2008           JR NZ,4870            
  4868  cd7e49         CALL 497E             
  486B  cdd846         CALL 46D8             
  486E  18f1           JR 4861               

L02_4870:      ; vient de 02:4866
  4870  fea6           CP A6                 
  4872  2006           JR NZ,487A            
  4874  cd7e49         CALL 497E             
  4877  c3fd46         JP 46FD               

L02_487A:      ; vient de 02:4872
  487A  fea9           CP A9                 
  487C  2006           JR NZ,4884            
  487E  cde546         CALL 46E5             
  4881  c3e846         JP 46E8               

L02_4884:      ; vient de 02:487C
  4884  fea7           CP A7                 
L02_4886:      ; vient de 02:489A, 02:489E
  4886  ca8f58         JP Z,588F             
  4889  fe49           CP 49                 
  488B  200b           JR NZ,4898            
  488D  cd2949         CALL 4929             
  4890  3e49           LD A,49               
  4892  cd8f58         CALL 588F             
  4895  c35247         JP 4752               

L02_4898:      ; vient de 02:488B
  4898  feb0           CP B0                 
  489A  28ea           JR Z,4886             
  489C  feb2           CP B2                 
  489E  28e6           JR Z,4886             
  48A0  feb4           CP B4                 
  48A2  2025           JR NZ,48C9            
  48A4  df             RST 18                
  48A5  cd124c         CALL 4C12             
  48A8  cd0847         CALL 4708             
  48AB  cdb247         CALL 47B2             
  48AE  cd2949         CALL 4929             
  48B1  cdba46         CALL 46BA             
  48B4  cda621         CALL 21A6             
  48B7  df             RST 18                
  48B8  cde910         CALL 10E9             ; _OP3TOOP1
  48BB  cd9010         CALL 1090             ; _OP4TOOP2
  48BE  cd1047         CALL 4710             
  48C1  cdee46         CALL 46EE             
  48C4  cd5247         CALL 4752             
L02_48C7:      ; vient de 02:48D4
  48C7  1898           JR 4861               

L02_48C9:      ; vient de 02:48A2
  48C9  feb1           CP B1                 
  48CB  2009           JR NZ,48D6            
  48CD  df             RST 18                
  48CE  cd9947         CALL 4799             
L02_48D1:      ; vient de 02:48DE
  48D1  cd4248         CALL 4842             
  48D4  18f1           JR 48C7               

L02_48D6:      ; vient de 02:48CB
  48D6  feb3           CP B3                 
  48D8  2006           JR NZ,48E0            
  48DA  df             RST 18                
  48DB  cdb747         CALL 47B7             
  48DE  18f1           JR 48D1               

L02_48E0:      ; vient de 02:48D8
  48E0  feb5           CP B5                 
  48E2  200a           JR NZ,48EE            
  48E4  df             RST 18                
  48E5  cde947         CALL 47E9             
L02_48E8:      ; vient de 02:485B
  48E8  cd3849         CALL 4938             
  48EB  c35247         JP 4752               

L02_48EE:      ; vient de 02:48E2
  48EE  fe4a           CP 4A                 
  48F0  200d           JR NZ,48FF            
  48F2  df             RST 18                
  48F3  cd2112         CALL 1221             ; _OP1SET0
  48F6  cd1f46         CALL 461F             
  48F9  cddf11         CALL 11DF             ; _OP1SET2
  48FC  c3a146         JP 46A1               

L02_48FF:      ; vient de 02:48F0
  48FF  fea0           CP A0                 
  4901  200d           JR NZ,4910            
  4903  cd1b49         CALL 491B             
  4906  df             RST 18                
  4907  cdcc11         CALL 11CC             ; _OP1SET4
  490A  cdee46         CALL 46EE             
  490D  c3fd46         JP 46FD               

L02_4910:      ; vient de 02:4901
  4910  fea2           CP A2                 
  4912  c2d50e         JP NZ,0ED5            
  4915  df             RST 18                
  4916  cd2112         CALL 1221             ; _OP1SET0
  4919  1857           JR 4972               

L02_491B:      ; vient de 02:4842, 02:4903
  491B  df             RST 18                
  491C  cdc711         CALL 11C7             ; _op1set1
  491F  3e15           LD A,15               
  4921  328cc0         LD (C08C),A           ; _OP1M
L02_4924:      ; calcule ^ (jeton F0h, routine à 2 arguments) ; vient de 02:492D, 02:4936, 02:496F
  4924  3ef0           LD A,F0               
  4926  c3214d         JP 4D21               

L02_4929:      ; vient de 02:488D, 02:48AE, 02:4AF6
  4929  df             RST 18                
  492A  cdd311         CALL 11D3             ; _OP1SET3
  492D  18f5           JR 4924               

L02_492F:      ; vient de 02:4B4D, 02:4B6D
  492F  cdfa4b         CALL 4BFA             
  4932  df             RST 18                
  4933  cdee4b         CALL 4BEE             
  4936  18ec           JR 4924               

L02_4938:      ; vient de 02:48E8, 02:4A95, 02:4AB2
  4938  cd7e49         CALL 497E             
  493B  c34548         JP 4845               

L02_493E:      ; vient de 02:4947, 02:4A68, 02:4A6D, 02:4A8B
  493E  df             RST 18                
  493F  cdfa4b         CALL 4BFA             
  4942  182e           JR 4972               

L02_4944:      ; vient de 02:4A4D, 02:4AA5
  4944  cdea4b         CALL 4BEA             
  4947  cd3e49         CALL 493E             
  494A  df             RST 18                
L02_494B:      ; vient de 02:498B, 02:4B0B
  494B  cdf64b         CALL 4BF6             
L02_494E:      ; vient de 02:4966, 02:4AC0, 02:4AD7, 02:4B40
  494E  df             RST 18                
  494F  cdee4b         CALL 4BEE             
  4952  181e           JR 4972               

L02_4954:      ; vient de 02:4A5B, 02:4ABA, 02:4B78
  4954  cdf64b         CALL 4BF6             
  4957  cd5d49         CALL 495D             
  495A  c35247         JP 4752               

L02_495D:      ; vient de 02:4957, 02:499A, 02:4ACA
  495D  df             RST 18                
  495E  cdea4b         CALL 4BEA             
  4961  180f           JR 4972               

L02_4963:      ; vient de 02:4A5F, 02:4AB6, 02:4B71
  4963  cdf24b         CALL 4BF2             
  4966  18e6           JR 494E               

L02_4968:      ; vient de 02:4B0F, 02:4B22
  4968  cdfa4b         CALL 4BFA             
  496B  df             RST 18                
  496C  cda349         CALL 49A3             
L02_496F:      ; vient de 02:4B37
  496F  cd2449         CALL 4924             
L02_4972:      ; vient de 02:4919, 02:4942, 02:4952, 02:4961, 02:497C
  4972  c3ee46         JP 46EE               

L02_4975:      ; vient de 02:4B3A, 02:4B87
  4975  df             RST 18                
  4976  cdf64b         CALL 4BF6             
  4979  cd7e49         CALL 497E             
  497C  18f4           JR 4972               

L02_497E:      ; calcule ² (jeton 4Ah, routine à 1 argument) ; 11 références
  497E  3e4a           LD A,4A               
  4980  c38f58         JP 588F               

L02_4983:      ; vient de 02:498E, 02:4B74, 02:4B7B
  4983  df             RST 18                
  4984  cdfa4b         CALL 4BFA             
  4987  c34548         JP 4845               

L02_498A:      ; vient de 02:4B50, 02:4B69
  498A  df             RST 18                
  498B  cd4b49         CALL 494B             
  498E  cd8349         CALL 4983             
  4991  df             RST 18                
  4992  cdfa4b         CALL 4BFA             
  4995  3ea6           LD A,A6               
  4997  cd8f58         CALL 588F             
  499A  cd5d49         CALL 495D             
L02_499D:      ; vient de 02:4BAC
  499D  cda146         CALL 46A1             
  49A0  c3ee46         JP 46EE               

L02_49A3:      ; vient de 02:496C, 02:4B26, 02:4B2E
  49A3  cdee4b         CALL 4BEE             
L02_49A6:      ; vient de 02:4B31
  49A6  df             RST 18                
  49A7  cdc711         CALL 11C7             ; _op1set1
  49AA  c33e4a         JP 4A3E               

L02_49AD:      ; vient de 02:45D4, 02:49CB
  49AD  fdcb0756       BIT 2,(IY+7)          
  49B1  f5             PUSH AF               
  49B2  2806           JR Z,49BA             
  49B4  cdb621         CALL 21B6             
  49B7  cdbe4b         CALL 4BBE             
L02_49BA:      ; vient de 02:49B2
  49BA  cd0c4c         CALL 4C0C             
  49BD  cdb621         CALL 21B6             
  49C0  cdc24b         CALL 4BC2             
  49C3  cdb621         CALL 21B6             
  49C6  cdc64b         CALL 4BC6             
  49C9  f1             POP AF                
  49CA  c9             RET                   

L02_49CB:      ; vient de 00:3956
  49CB  cdad49         CALL 49AD             
  49CE  f5             PUSH AF               
  49CF  cdb621         CALL 21B6             
  49D2  f1             POP AF                
  49D3  f5             PUSH AF               
  49D4  2806           JR Z,49DC             
  49D6  cdca4b         CALL 4BCA             
  49D9  cdb621         CALL 21B6             
L02_49DC:      ; vient de 02:49D4
  49DC  cdce4b         CALL 4BCE             
  49DF  cdb621         CALL 21B6             
  49E2  cdd24b         CALL 4BD2             
  49E5  df             RST 18                
  49E6  cdee4b         CALL 4BEE             
  49E9  f1             POP AF                
  49EA  f5             PUSH AF               
  49EB  cd214d         CALL 4D21             
  49EE  df             RST 18                
  49EF  f1             POP AF                
  49F0  f5             PUSH AF               
  49F1  fe60           CP 60                 
  49F3  2028           JR NZ,4A1D            
  49F5  cdb247         CALL 47B2             
  49F8  cdf64b         CALL 4BF6             
  49FB  df             RST 18                
  49FC  cdea4b         CALL 4BEA             
  49FF  cda146         CALL 46A1             
  4A02  f1             POP AF                
  4A03  280b           JR Z,4A10             
  4A05  df             RST 18                
  4A06  cdf24b         CALL 4BF2             
  4A09  df             RST 18                
  4A0A  cde64b         CALL 4BE6             
  4A0D  cda146         CALL 46A1             
L02_4A10:      ; vient de 02:4A03, 02:4A2F, 02:4A3C, 02:4B59
  4A10  df             RST 18                
  4A11  cdee4b         CALL 4BEE             
  4A14  cd9c4a         CALL 4A9C             
  4A17  cdfa4b         CALL 4BFA             
  4A1A  c39c4a         JP 4A9C               

L02_4A1D:      ; vient de 02:49F3
  4A1D  fe61           CP 61                 
  4A1F  2022           JR NZ,4A43            
  4A21  cdb247         CALL 47B2             
  4A24  cdf64b         CALL 4BF6             
  4A27  df             RST 18                
  4A28  cdea4b         CALL 4BEA             
  4A2B  cd3e4a         CALL 4A3E             
  4A2E  f1             POP AF                
  4A2F  28df           JR Z,4A10             
  4A31  df             RST 18                
  4A32  cdf24b         CALL 4BF2             
  4A35  df             RST 18                
  4A36  cde64b         CALL 4BE6             
  4A39  cd3e4a         CALL 4A3E             
  4A3C  18d2           JR 4A10               

L02_4A3E:      ; calcule - (jeton 61h, routine à 2 arguments) ; 11 références
  4A3E  3e61           LD A,61               
  4A40  c3214d         JP 4D21               

L02_4A43:      ; vient de 02:4A1F
  4A43  fe70           CP 70                 
  4A45  202c           JR NZ,4A73            
  4A47  f1             POP AF                
  4A48  200b           JR NZ,4A55            
  4A4A  cdb247         CALL 47B2             
L02_4A4D:      ; vient de 02:4A55
  4A4D  cd4449         CALL 4944             
L02_4A50:      ; vient de 02:4A62, 02:4A6B, 02:4B7E, 02:4BAF, 02:4C6E
  4A50  cda146         CALL 46A1             
  4A53  df             RST 18                
  4A54  c9             RET                   

L02_4A55:      ; vient de 02:4A48
  4A55  cd4d4a         CALL 4A4D             
  4A58  cdb247         CALL 47B2             
  4A5B  cd5449         CALL 4954             
  4A5E  df             RST 18                
  4A5F  cd6349         CALL 4963             
  4A62  cd504a         CALL 4A50             
  4A65  cde64b         CALL 4BE6             
  4A68  cd3e49         CALL 493E             
  4A6B  18e3           JR 4A50               

L02_4A6D:      ; vient de 02:4AE0
  4A6D  cd3e49         CALL 493E             
  4A70  c3a146         JP 46A1               

L02_4A73:      ; vient de 02:4A45
  4A73  fe71           CP 71                 
  4A75  c2fe4a         JP NZ,4AFE            
  4A78  f1             POP AF                
  4A79  202a           JR NZ,4AA5            
  4A7B  cdf64b         CALL 4BF6             
  4A7E  df             RST 18                
  4A7F  cdee4b         CALL 4BEE             
  4A82  cd1f46         CALL 461F             
  4A85  cdb247         CALL 47B2             
  4A88  cdea4b         CALL 4BEA             
  4A8B  cd3e49         CALL 493E             
  4A8E  cd3e4a         CALL 4A3E             
  4A91  df             RST 18                
  4A92  cdee4b         CALL 4BEE             
  4A95  cd3849         CALL 4938             
  4A98  df             RST 18                
L02_4A99:      ; vient de 02:4AF0, 02:4B62
  4A99  cdf64b         CALL 4BF6             
L02_4A9C:      ; 9 références
  4A9C  3a89c0         LD A,(C089)           ; _OP1
  4A9F  e61e           AND 1E                
  4AA1  c8             RET Z                 
  4AA2  c3d716         JP 16D7               

L02_4AA5:      ; vient de 02:4A79
  4AA5  cd4449         CALL 4944             
  4AA8  cd3e4a         CALL 4A3E             
  4AAB  cd8946         CALL 4689             
  4AAE  df             RST 18                
  4AAF  cdee4b         CALL 4BEE             
  4AB2  cd3849         CALL 4938             
  4AB5  df             RST 18                
  4AB6  cd6349         CALL 4963             
  4AB9  df             RST 18                
  4ABA  cd5449         CALL 4954             
  4ABD  cd3e4a         CALL 4A3E             
  4AC0  cd4e49         CALL 494E             
  4AC3  df             RST 18                
  4AC4  cdea4b         CALL 4BEA             
  4AC7  cdb247         CALL 47B2             
  4ACA  cd5d49         CALL 495D             
  4ACD  cd5247         CALL 4752             
  4AD0  df             RST 18                
  4AD1  cd124c         CALL 4C12             
  4AD4  cde64b         CALL 4BE6             
  4AD7  cd4e49         CALL 494E             
  4ADA  cd3e4a         CALL 4A3E             
  4ADD  cdb247         CALL 47B2             
  4AE0  cd6d4a         CALL 4A6D             
  4AE3  df             RST 18                
  4AE4  cde64b         CALL 4BE6             
  4AE7  cd9c4a         CALL 4A9C             
  4AEA  cdf24b         CALL 4BF2             
  4AED  cd9c4a         CALL 4A9C             
  4AF0  cd994a         CALL 4A99             
  4AF3  cdee4b         CALL 4BEE             
  4AF6  cd2949         CALL 4929             
  4AF9  cd4548         CALL 4845             
  4AFC  df             RST 18                
  4AFD  c9             RET                   

L02_4AFE:      ; vient de 02:4A75
  4AFE  fef0           CP F0                 
  4B00  c2d50e         JP NZ,0ED5            
  4B03  cdea4b         CALL 4BEA             
  4B06  cde54c         CALL 4CE5             
  4B09  2042           JR NZ,4B4D            
  4B0B  cd4b49         CALL 494B             
  4B0E  df             RST 18                
  4B0F  cd6849         CALL 4968             
  4B12  f1             POP AF                
  4B13  2841           JR Z,4B56             
  4B15  df             RST 18                
  4B16  cde64b         CALL 4BE6             
  4B19  cde54c         CALL 4CE5             
  4B1C  2048           JR NZ,4B66            
  4B1E  cdf24b         CALL 4BF2             
  4B21  df             RST 18                
  4B22  cd6849         CALL 4968             
  4B25  df             RST 18                
  4B26  cda349         CALL 49A3             
  4B29  df             RST 18                
  4B2A  cdfa4b         CALL 4BFA             
  4B2D  df             RST 18                
  4B2E  cda349         CALL 49A3             
  4B31  cda649         CALL 49A6             
  4B34  cdb247         CALL 47B2             
  4B37  cd6f49         CALL 496F             
  4B3A  cd7549         CALL 4975             
  4B3D  cda146         CALL 46A1             
  4B40  cd4e49         CALL 494E             
  4B43  df             RST 18                
  4B44  cde64b         CALL 4BE6             
  4B47  cd9c4a         CALL 4A9C             
  4B4A  c3b24b         JP 4BB2               

L02_4B4D:      ; vient de 02:4B09
  4B4D  cd2f49         CALL 492F             
  4B50  cd8a49         CALL 498A             
  4B53  f1             POP AF                
  4B54  200f           JR NZ,4B65            
L02_4B56:      ; vient de 02:4B13
  4B56  cdb247         CALL 47B2             
  4B59  cd104a         CALL 4A10             
  4B5C  cdea4b         CALL 4BEA             
  4B5F  cd9c4a         CALL 4A9C             
  4B62  c3994a         JP 4A99               

L02_4B65:      ; vient de 02:4B54
  4B65  df             RST 18                
L02_4B66:      ; vient de 02:4B1C
  4B66  cd0c4c         CALL 4C0C             
  4B69  cd8a49         CALL 498A             
  4B6C  df             RST 18                
  4B6D  cd2f49         CALL 492F             
  4B70  df             RST 18                
  4B71  cd6349         CALL 4963             
  4B74  cd8349         CALL 4983             
  4B77  df             RST 18                
  4B78  cd5449         CALL 4954             
  4B7B  cd8349         CALL 4983             
  4B7E  cd504a         CALL 4A50             
  4B81  cdee4b         CALL 4BEE             
  4B84  cdb247         CALL 47B2             
  4B87  cd7549         CALL 4975             
  4B8A  df             RST 18                
  4B8B  cd124c         CALL 4C12             
  4B8E  cdfa4b         CALL 4BFA             
  4B91  cd7e49         CALL 497E             
  4B94  cdb247         CALL 47B2             
  4B97  cd4548         CALL 4845             
  4B9A  cd3e4a         CALL 4A3E             
  4B9D  df             RST 18                
  4B9E  cdfa4b         CALL 4BFA             
  4BA1  3ea6           LD A,A6               
  4BA3  cdf145         CALL 45F1             
  4BA6  cde64b         CALL 4BE6             
  4BA9  cdee46         CALL 46EE             
  4BAC  cd9d49         CALL 499D             
  4BAF  cd504a         CALL 4A50             
L02_4BB2:      ; vient de 02:4B4A
  4BB2  cdea4b         CALL 4BEA             
  4BB5  cd9c4a         CALL 4A9C             
  4BB8  cdf24b         CALL 4BF2             
  4BBB  c39c4a         JP 4A9C               

L02_4BBE:      ; vient de 00:3962, 02:49B7
  4BBE  1e14           LD E,14               
  4BC0  1812           JR 4BD4               

L02_4BC2:      ; vient de 00:3968, 02:49C0
  4BC2  1e28           LD E,28               
  4BC4  180e           JR 4BD4               

L02_4BC6:      ; vient de 00:396E, 02:49C6
  4BC6  1e3c           LD E,3C               
  4BC8  180a           JR 4BD4               

L02_4BCA:      ; vient de 02:49D6
  4BCA  1e50           LD E,50               
  4BCC  1806           JR 4BD4               

L02_4BCE:      ; vient de 02:49DC
  4BCE  1e64           LD E,64               
  4BD0  1802           JR 4BD4               

L02_4BD2:      ; vient de 02:49E2
  4BD2  1e78           LD E,78               
L02_4BD4:      ; vient de 02:4BC0, 02:4BC4, 02:4BC8, 02:4BCC, 02:4BD0
  4BD4  2ae2c9         LD HL,(C9E2)          
  4BD7  cd0d22         CALL 220D             
  4BDA  af             XOR A                 
  4BDB  57             LD D,A                
  4BDC  ed52           SBC HL,DE             
  4BDE  eb             EX DE,HL              
  4BDF  cd9a11         CALL 119A             ; _MOVFROP1
  4BE2  23             INC HL                
  4BE3  c32611         JP 1126               ; _MOV10B

L02_4BE6:      ; 11 références
  4BE6  1e14           LD E,14               
  4BE8  1812           JR 4BFC               

L02_4BEA:      ; 15 références
  4BEA  1e28           LD E,28               
  4BEC  180e           JR 4BFC               

L02_4BEE:      ; 13 références
  4BEE  1e3c           LD E,3C               
  4BF0  180a           JR 4BFC               

L02_4BF2:      ; 6 références
  4BF2  1e50           LD E,50               
  4BF4  1806           JR 4BFC               

L02_4BF6:      ; 7 références
  4BF6  1e64           LD E,64               
  4BF8  1802           JR 4BFC               

L02_4BFA:      ; 9 références
  4BFA  1e78           LD E,78               
L02_4BFC:      ; vient de 02:4BE8, 02:4BEC, 02:4BF0, 02:4BF4, 02:4BF8
  4BFC  2ae2c9         LD HL,(C9E2)          
  4BFF  cd0d22         CALL 220D             
  4C02  af             XOR A                 
  4C03  57             LD D,A                
  4C04  ed52           SBC HL,DE             
  4C06  1189c0         LD DE,C089            ; adresse de _OP1
  4C09  c3e921         JP 21E9               

L02_4C0C:      ; vient de 02:4628, 02:4822, 02:49BA, 02:4B66
  4C0C  2a93d2         LD HL,(D293)          
  4C0F  22e4c9         LD (C9E4),HL          
L02_4C12:      ; 8 références
  4C12  fdcb07e6       SET 4,(IY+7)          
  4C16  c9             RET                   

L02_4C17:      ; utilisée seulement par du calcul de nDer ; vient de 02:618A
  4C17  f5             PUSH AF               
  4C18  cd4a23         CALL 234A             
  4C1B  cdd94c         CALL 4CD9             
  4C1E  df             RST 18                
  4C1F  cde910         CALL 10E9             ; _OP3TOOP1
  4C22  cd1439         CALL 3914             
  4C25  cdb621         CALL 21B6             
  4C28  213a4c         LD HL,4C3A            
  4C2B  cd410f         CALL 0F41             
  4C2E  cd024d         CALL 4D02             
  4C31  df             RST 18                
  4C32  cde910         CALL 10E9             ; _OP3TOOP1
  4C35  cdbe3d         CALL 3DBE             
  4C38  181f           JR 4C59               

L02_4C3A:      ; reprise après une erreur, filets posés en 02:4C50, 02:4C28
  4C3A  f1             POP AF                
  4C3B  21e8c9         LD HL,C9E8            
  4C3E  35             DEC (HL)              
  4C3F  c3a962         JP 62A9               

L02_4C42:      ; vient de 02:4E13
  4C42  f5             PUSH AF               
  4C43  cd4522         CALL 2245             
  4C46  cd4f22         CALL 224F             
  4C49  d7             RST 10                
  4C4A  dac00e         JP C,0EC0             
  4C4D  cd1439         CALL 3914             
  4C50  213a4c         LD HL,4C3A            
  4C53  cd410f         CALL 0F41             
  4C56  cd024d         CALL 4D02             
L02_4C59:      ; vient de 02:4C38
  4C59  cdd016         CALL 16D0             
  4C5C  cd1a39         CALL 391A             
  4C5F  d7             RST 10                
  4C60  cd2039         CALL 3920             
  4C63  3a89c0         LD A,(C089)           ; _OP1
  4C66  e61e           AND 1E                
  4C68  280c           JR Z,4C76             
  4C6A  df             RST 18                
  4C6B  cd2112         CALL 1221             ; _OP1SET0
  4C6E  cd504a         CALL 4A50             
  4C71  cd1a39         CALL 391A             
  4C74  1804           JR 4C7A               

L02_4C76:      ; vient de 02:4C68
  4C76  cd2639         CALL 3926             
  4C79  df             RST 18                
L02_4C7A:      ; vient de 02:4C74
  4C7A  df             RST 18                
  4C7B  3e22           LD A,22               
  4C7D  cd2c39         CALL 392C             
  4C80  cda146         CALL 46A1             
  4C83  cdc94c         CALL 4CC9             
  4C86  cdd10f         CALL 0FD1             
  4C89  cdab66         CALL 66AB             
  4C8C  cda621         CALL 21A6             
  4C8F  cdd016         CALL 16D0             
  4C92  df             RST 18                
  4C93  cd7a22         CALL 227A             
  4C96  2115c6         LD HL,C615            
  4C99  e7             RST 20                
  4C9A  cd3e4a         CALL 4A3E             
  4C9D  cdc94c         CALL 4CC9             
  4CA0  cd3e4a         CALL 4A3E             
  4CA3  df             RST 18                
  4CA4  2115c6         LD HL,C615            
  4CA7  e7             RST 20                
  4CA8  cd6117         CALL 1761             
  4CAB  cd4548         CALL 4845             
  4CAE  cd670f         CALL 0F67             
  4CB1  21e8c9         LD HL,C9E8            
  4CB4  35             DEC (HL)              
  4CB5  cd9662         CALL 6296             
  4CB8  f1             POP AF                
  4CB9  c2f321         JP NZ,21F3            
  4CBC  cdd121         CALL 21D1             
  4CBF  df             RST 18                
  4CC0  cde910         CALL 10E9             ; _OP3TOOP1
  4CC3  cdd716         CALL 16D7             
  4CC6  c3b621         JP 21B6               

L02_4CC9:      ; vient de 02:4C83, 02:4C9D
  4CC9  df             RST 18                
  4CCA  cd1a39         CALL 391A             
  4CCD  cdbe3d         CALL 3DBE             
  4CD0  cd3239         CALL 3932             
  4CD3  cd3839         CALL 3938             
  4CD6  cd1a17         CALL 171A             
L02_4CD9:      ; vient de 02:4C1B
  4CD9  3a89c0         LD A,(C089)           ; _OP1
  4CDC  e61e           AND 1E                
  4CDE  c8             RET Z                 
  4CDF  fe04           CP 04                 
  4CE1  c8             RET Z                 
  4CE2  c3b00e         JP 0EB0               

L02_4CE5:      ; vient de 02:4B06, 02:4B19
  4CE5  3a89c0         LD A,(C089)           ; _OP1
  4CE8  e61e           AND 1E                
  4CEA  ca5b7b         JP Z,7B5B             
  4CED  cd0558         CALL 5805             
L02_4CF0:      ; vient de 02:4CFE
  4CF0  e5             PUSH HL               
  4CF1  cd4e69         CALL 694E             
  4CF4  cd5b7b         CALL 7B5B             
  4CF7  2007           JR NZ,4D00            
  4CF9  e1             POP HL                
  4CFA  2b             DEC HL                
  4CFB  7c             LD A,H                
  4CFC  b5             OR L                  
  4CFD  c8             RET Z                 
  4CFE  18f0           JR 4CF0               

L02_4D00:      ; vient de 02:4CF7
  4D00  e1             POP HL                
  4D01  c9             RET                   

L02_4D02:      ; vient de 02:4C2E, 02:4C56
  4D02  21e8c9         LD HL,C9E8            
  4D05  34             INC (HL)              
  4D06  7e             LD A,(HL)             
  4D07  fe03           CP 03                 
  4D09  cad90e         JP Z,0ED9             
  4D0C  c9             RET                   

  4D0D  db 00h,FEh,FBh,17h,45h,32h,92h,51h,99h,43h   ; nombre 1.7453292519943e-2

  4D17  db 00h,01h,FCh,57h,29h,57h,79h,51h,30h,82h   ; nombre 5.7295779513082e1

L02_4D21:      ; calcule une fonction ou un opérateur à 2 arguments ; 8 références
  4D21  cd2d17         CALL 172D             
  4D24  217dd2         LD HL,D27D            
  4D27  3600           LD (HL),00            
L02_4D29:      ; 11 références
  4D29  f5             PUSH AF               
  4D2A  cd4a23         CALL 234A             
  4D2D  3a9fc0         LD A,(C09F)           ; _OP3
  4D30  e61f           AND 1F                
  4D32  57             LD D,A                
  4D33  fe01           CP 01                 
  4D35  c4f321         CALL NZ,21F3          
  4D38  7a             LD A,D                
  4D39  cd5012         CALL 1250             
  4D3C  47             LD B,A                
  4D3D  cdd10f         CALL 0FD1             
  4D40  80             ADD A,B               
  4D41  2004           JR NZ,4D47            
  4D43  cf             RST 08                
  4D44  cde910         CALL 10E9             ; _OP3TOOP1
L02_4D47:      ; vient de 02:4D41
  4D47  4f             LD C,A                
  4D48  f1             POP AF                
  4D49  47             LD B,A                
  4D4A  fe84           CP 84                 
  4D4C  2009           JR NZ,4D57            
  4D4E  79             LD A,C                
  4D4F  b7             OR A                  
L02_4D50:      ; vient de 02:4D5D, 02:4D69
  4D50  c2b00e         JP NZ,0EB0            
  4D53  cd8636         CALL 3686             
  4D56  c9             RET                   

L02_4D57:      ; vient de 02:4D4C
  4D57  fe85           CP 85                 
  4D59  2008           JR NZ,4D63            
  4D5B  79             LD A,C                
  4D5C  b7             OR A                  
  4D5D  20f1           JR NZ,4D50            
  4D5F  cd8c36         CALL 368C             
  4D62  c9             RET                   

L02_4D63:      ; vient de 02:4D59
  4D63  fe83           CP 83                 
  4D65  2008           JR NZ,4D6F            
  4D67  79             LD A,C                
  4D68  b7             OR A                  
  4D69  20e5           JR NZ,4D50            
  4D6B  cd9236         CALL 3692             
  4D6E  c9             RET                   

L02_4D6F:      ; vient de 02:4D65
  4D6F  fe60           CP 60                 
  4D71  ca9c53         JP Z,539C             
  4D74  fe61           CP 61                 
  4D76  cafe53         JP Z,53FE             
  4D79  fe70           CP 70                 
  4D7B  ca0654         JP Z,5406             
  4D7E  fe71           CP 71                 
  4D80  cae254         JP Z,54E2             
  4D83  fef0           CP F0                 
  4D85  ca0c51         JP Z,510C             
  4D88  fef1           CP F1                 
  4D8A  ca3d51         JP Z,513D             
  4D8D  fe50           CP 50                 
  4D8F  ca2250         JP Z,5022             
  4D92  fe55           CP 55                 
  4D94  ca2250         JP Z,5022             
  4D97  fe12           CP 12                 
  4D99  ca4851         JP Z,5148             
  4D9C  feef           CP EF                 
  4D9E  ca7c52         JP Z,527C             
  4DA1  fe16           CP 16                 
  4DA3  cacc51         JP Z,51CC             
  4DA6  fe17           CP 17                 
  4DA8  ca0552         JP Z,5205             
  4DAB  fe18           CP 18                 
  4DAD  ca1d52         JP Z,521D             
  4DB0  fe1e           CP 1E                 
  4DB2  ca544e         JP Z,4E54             
  4DB5  fe1f           CP 1F                 
  4DB7  ca594e         JP Z,4E59             
  4DBA  fe13           CP 13                 
  4DBC  ca8a4f         JP Z,4F8A             
  4DBF  fe14           CP 14                 
  4DC1  ca834f         JP Z,4F83             
  4DC4  fe15           CP 15                 
  4DC6  ca5e4e         JP Z,4E5E             
  4DC9  fe40           CP 40                 
  4DCB  ca394e         JP Z,4E39             
  4DCE  fe30           CP 30                 
  4DD0  ca3e4e         JP Z,4E3E             
  4DD3  fe31           CP 31                 
  4DD5  ca434e         JP Z,4E43             
  4DD8  fe81           CP 81                 
  4DDA  ca4a4e         JP Z,4E4A             
  4DDD  fe80           CP 80                 
  4DDF  ca4f4e         JP Z,4E4F             
  4DE2  fe51           CP 51                 
  4DE4  ca674e         JP Z,4E67             
  4DE7  fe53           CP 53                 
  4DE9  ca6c4e         JP Z,4E6C             
  4DEC  fe52           CP 52                 
  4DEE  ca714e         JP Z,4E71             
  4DF1  fe54           CP 54                 
  4DF3  ca764e         JP Z,4E76             
  4DF6  fe2a           CP 2A                 
  4DF8  ca5f55         JP Z,555F             
  4DFB  fe2b           CP 2B                 
  4DFD  ca6555         JP Z,5565             
  4E00  fe23           CP 23                 
  4E02  cac455         JP Z,55C4             
  4E05  fe22           CP 22                 
  4E07  ca8956         JP Z,5689             
  4E0A  fe20           CP 20                 
  4E0C  cab056         JP Z,56B0             
  4E0F  fe2c           CP 2C                 
  4E11  2004           JR NZ,4E17            
  4E13  cd424c         CALL 4C42             
  4E16  c9             RET                   

L02_4E17:      ; vient de 02:4E11
  4E17  fe82           CP 82                 
  4E19  2011           JR NZ,4E2C            
  4E1B  79             LD A,C                
  4E1C  b7             OR A                  
  4E1D  c2b00e         JP NZ,0EB0            
  4E20  cd9c22         CALL 229C             
  4E23  cd9836         CALL 3698             
  4E26  ca2112         JP Z,1221             ; _OP1SET0
  4E29  c3c711         JP 11C7               ; _op1set1

L02_4E2C:      ; vient de 02:4E19
  4E2C  fefc           CP FC                 
  4E2E  ca2c56         JP Z,562C             
  4E31  fefd           CP FD                 
  4E33  ca8256         JP Z,5682             
  4E36  c3b40e         JP 0EB4               

L02_4E39:      ; calcul de and, 2 arguments ; vient de 02:4DCB
  4E39  219e36         LD HL,369E            
  4E3C  1808           JR 4E46               

L02_4E3E:      ; calcul de or, 2 arguments ; vient de 02:4DD0
  4E3E  21a436         LD HL,36A4            
  4E41  1803           JR 4E46               

L02_4E43:      ; calcul de xor, 2 arguments ; vient de 02:4DD5
  4E43  21aa36         LD HL,36AA            
L02_4E46:      ; vient de 02:4E3C, 02:4E41
  4E46  cdb036         CALL 36B0             
  4E49  c9             RET                   

L02_4E4A:      ; calcul de nCr, 2 arguments ; vient de 02:4DDA
  4E4A  212266         LD HL,6622            
  4E4D  1812           JR 4E61               

L02_4E4F:      ; calcul de nPr, 2 arguments ; vient de 02:4DDF
  4E4F  212666         LD HL,6626            
  4E52  180d           JR 4E61               

L02_4E54:      ; calcul de lcm, 2 arguments ; vient de 02:4DB2
  4E54  21f06c         LD HL,6CF0            
  4E57  1808           JR 4E61               

L02_4E59:      ; calcul de gcd, 2 arguments ; vient de 02:4DB7
  4E59  219c6c         LD HL,6C9C            
  4E5C  1837           JR 4E95               

L02_4E5E:      ; calcul de mod, 2 arguments ; vient de 02:4DC6
  4E5E  21326c         LD HL,6C32            
L02_4E61:      ; vient de 02:4E4D, 02:4E52, 02:4E57
  4E61  79             LD A,C                
L02_4E62:      ; vient de 02:4E98
  4E62  b7             OR A                  
  4E63  c2b00e         JP NZ,0EB0            
  4E66  e9             JP (HL)               

L02_4E67:      ; calcul de <, 2 arguments ; vient de 02:4DE4
  4E67  21746e         LD HL,6E74            
  4E6A  180d           JR 4E79               

L02_4E6C:      ; calcul de ≤, 2 arguments ; vient de 02:4DE9
  4E6C  21b636         LD HL,36B6            
  4E6F  1808           JR 4E79               

L02_4E71:      ; calcul de >, 2 arguments ; vient de 02:4DEE
  4E71  21866e         LD HL,6E86            
  4E74  1803           JR 4E79               

L02_4E76:      ; calcul de ≥, 2 arguments ; vient de 02:4DF3
  4E76  21bc36         LD HL,36BC            
L02_4E79:      ; vient de 02:4E6A, 02:4E6F, 02:4E74
  4E79  79             LD A,C                
  4E7A  fe44           CP 44                 
  4E7C  284e           JR Z,4ECC             
  4E7E  fe40           CP 40                 
  4E80  2837           JR Z,4EB9             
  4E82  fe04           CP 04                 
  4E84  2840           JR Z,4EC6             
  4E86  b7             OR A                  
  4E87  c2b00e         JP NZ,0EB0            
  4E8A  cd8e4e         CALL 4E8E             
  4E8D  c9             RET                   

L02_4E8E:      ; vient de 02:4E8A
  4E8E  e9             JP (HL)               

  4E8F  79             LD A,C                
  4E90  b7             OR A                  
  4E91  c2b00e         JP NZ,0EB0            
  4E94  c9             RET                   

L02_4E95:      ; vient de 02:4E5C, 02:4F9A
  4E95  79             LD A,C                
  4E96  fe44           CP 44                 
  4E98  20c8           JR NZ,4E62            
  4E9A  1830           JR 4ECC               

L02_4E9C:      ; vient de 02:53F0
  4E9C  d1             POP DE                
L02_4E9D:      ; vient de 02:5131, 02:51C0, 02:54DF, 02:553E
  4E9D  cd2d17         CALL 172D             
  4EA0  fe44           CP 44                 
  4EA2  2828           JR Z,4ECC             
  4EA4  fe40           CP 40                 
  4EA6  2811           JR Z,4EB9             
  4EA8  fe04           CP 04                 
  4EAA  281a           JR Z,4EC6             
  4EAC  cdfb16         CALL 16FB             
  4EAF  fe41           CP 41                 
  4EB1  2806           JR Z,4EB9             
  4EB3  fe50           CP 50                 
  4EB5  2802           JR Z,4EB9             
  4EB7  fe51           CP 51                 
L02_4EB9:      ; vient de 02:4E80, 02:4EA6, 02:4EB1, 02:4EB5
  4EB9  caa04f         JP Z,4FA0             
  4EBC  fe05           CP 05                 
  4EBE  2806           JR Z,4EC6             
  4EC0  fe14           CP 14                 
  4EC2  2802           JR Z,4EC6             
  4EC4  fe15           CP 15                 
L02_4EC6:      ; vient de 02:4E84, 02:4EAA, 02:4EBE, 02:4EC2
  4EC6  caa94f         JP Z,4FA9             
  4EC9  cd2056         CALL 5620             
L02_4ECC:      ; 6 références
  4ECC  78             LD A,B                
  4ECD  37             SCF                   
  4ECE  f5             PUSH AF               
  4ECF  cd4a57         CALL 574A             
  4ED2  c2b80e         JP NZ,0EB8            
  4ED5  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  4ED9  b7             OR A                  
  4EDA  2804           JR Z,4EE0             
  4EDC  eb             EX DE,HL              
L02_4EDD:      ; vient de 02:5559
  4EDD  cd7258         CALL 5872             
L02_4EE0:      ; vient de 02:4EDA, 02:555C, 02:570F
  4EE0  cd4022         CALL 2240             
L02_4EE3:      ; vient de 02:4F0F, 02:4F60
  4EE3  cd3622         CALL 2236             
  4EE6  cd4b69         CALL 694B             
  4EE9  f1             POP AF                
  4EEA  f5             PUSH AF               
  4EEB  3805           JR C,4EF2             
  4EED  cd9758         CALL 5897             
  4EF0  1818           JR 4F0A               

L02_4EF2:      ; vient de 02:4EEB
  4EF2  df             RST 18                
  4EF3  cd8769         CALL 6987             
  4EF6  f1             POP AF                
  4EF7  f5             PUSH AF               
  4EF8  fe13           CP 13                 
  4EFA  2804           JR Z,4F00             
  4EFC  fe14           CP 14                 
  4EFE  2007           JR NZ,4F07            
L02_4F00:      ; vient de 02:4EFA
  4F00  2a25ce         LD HL,(CE25)          
  4F03  23             INC HL                
  4F04  2225ce         LD (CE25),HL          
L02_4F07:      ; vient de 02:4EFE
  4F07  cd294d         CALL 4D29             
L02_4F0A:      ; vient de 02:4EF0
  4F0A  cd154f         CALL 4F15             
  4F0D  3830           JR C,4F3F             
  4F0F  20d2           JR NZ,4EE3            
  4F11  f1             POP AF                
  4F12  c3fa59         JP 59FA               

L02_4F15:      ; vient de 02:4F0A, 02:4FF7
  4F15  cdc221         CALL 21C2             
  4F18  cdc90f         CALL 0FC9             
  4F1B  2007           JR NZ,4F24            
  4F1D  cdf616         CALL 16F6             
  4F20  200a           JR NZ,4F2C            
  4F22  37             SCF                   
  4F23  c9             RET                   

L02_4F24:      ; vient de 02:4F1B
  4F24  cdf616         CALL 16F6             
  4F27  2803           JR Z,4F2C             
  4F29  cdee0f         CALL 0FEE             
L02_4F2C:      ; vient de 02:4F20, 02:4F27
  4F2C  cd9f69         CALL 699F             
  4F2F  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  4F32  2b             DEC HL                
  4F33  7c             LD A,H                
  4F34  b5             OR L                  
L02_4F35:      ; vient de 02:5A73, 02:7DA5, 02:7EAF
  4F35  22c4c0         LD (C0C4),HL          ; _OP6+4
L02_4F38:      ; vient de 02:55D4
  4F38  22c8c0         LD (C0C8),HL          ; _OP6+8
  4F3B  22c0c0         LD (C0C0),HL          ; _OP6
  4F3E  c9             RET                   

L02_4F3F:      ; liste élément par élément : un résultat complexe fait convertir la liste déjà construite, puis lever le bit 0 de (IY+0) ; vient de 02:4F0D
  4F3F  cd624f         CALL 4F62             
  4F42  cdd436         CALL 36D4             
  4F45  cdc063         CALL 63C0             
  4F48  ed4bdcc0       LD BC,(C0DC)          
  4F4C  b7             OR A                  
  4F4D  ed42           SBC HL,BC             
  4F4F  200c           JR NZ,4F5D            
  4F51  2adbc0         LD HL,(C0DB)          
  4F54  be             CP (HL)               
  4F55  2006           JR NZ,4F5D            
  4F57  cdd436         CALL 36D4             
  4F5A  cdda36         CALL 36DA             
L02_4F5D:      ; vient de 02:4F4F, 02:4F55
  4F5D  cdfb16         CALL 16FB             
  4F60  1881           JR 4EE3               

L02_4F62:      ; vient de 02:4F3F, 02:5014
  4F62  cdd436         CALL 36D4             
  4F65  cde036         CALL 36E0             
  4F68  c5             PUSH BC               
  4F69  ed4bd9c0       LD BC,(C0D9)          
  4F6D  cdd436         CALL 36D4             
  4F70  b7             OR A                  
  4F71  ed42           SBC HL,BC             
  4F73  c1             POP BC                
  4F74  c0             RET NZ                
  4F75  21d8c0         LD HL,C0D8            
  4F78  be             CP (HL)               
  4F79  c0             RET NZ                
  4F7A  ed53d9c0       LD (C0D9),DE          
  4F7E  78             LD A,B                
  4F7F  32d8c0         LD (C0D8),A           
  4F82  c9             RET                   

L02_4F83:      ; calcul de min, 2 arguments ; vient de 02:4DC1
  4F83  212a66         LD HL,662A            
  4F86  3e01           LD A,01               
  4F88  1804           JR 4F8E               

L02_4F8A:      ; calcul de max, 2 arguments ; vient de 02:4DBC
  4F8A  213966         LD HL,6639            
  4F8D  af             XOR A                 
L02_4F8E:      ; vient de 02:4F88
  4F8E  cd705f         CALL 5F70             
  4F91  57             LD D,A                
  4F92  79             LD A,C                
  4F93  fe55           CP 55                 
  4F95  cacc4e         JP Z,4ECC             
  4F98  fe11           CP 11                 
  4F9A  c2954e         JP NZ,4E95            
  4F9D  c32965         JP 6529               

L02_4FA0:      ; vient de 02:4EB9, 02:50FE
  4FA0  78             LD A,B                
  4FA1  b7             OR A                  
  4FA2  f5             PUSH AF               
  4FA3  df             RST 18                
  4FA4  cde910         CALL 10E9             ; _OP3TOOP1
  4FA7  1809           JR 4FB2               

L02_4FA9:      ; vient de 02:4EC6, 02:50F9
  4FA9  c5             PUSH BC               
  4FAA  e6f0           AND F0                
  4FAC  cc4522         CALL Z,2245           
  4FAF  f1             POP AF                
  4FB0  37             SCF                   
  4FB1  f5             PUSH AF               
L02_4FB2:      ; vient de 02:4FA7
  4FB2  cdd957         CALL 57D9             
  4FB5  22c8c0         LD (C0C8),HL          ; _OP6+8
  4FB8  2803           JR Z,4FBD             
  4FBA  cd7258         CALL 5872             
L02_4FBD:      ; vient de 02:4FB8, 02:5020
  4FBD  cdb621         CALL 21B6             
  4FC0  cd4022         CALL 2240             
  4FC3  df             RST 18                
L02_4FC4:      ; vient de 02:4FFC
  4FC4  cd9069         CALL 6990             
  4FC7  cd5423         CALL 2354             
  4FCA  cdc90f         CALL 0FC9             
  4FCD  2010           JR NZ,4FDF            
  4FCF  cf             RST 08                
  4FD0  cd7823         CALL 2378             
  4FD3  f1             POP AF                
  4FD4  f5             PUSH AF               
  4FD5  3015           JR NC,4FEC            
  4FD7  cd3f14         CALL 143F             
  4FDA  cd3214         CALL 1432             
  4FDD  180d           JR 4FEC               

L02_4FDF:      ; vient de 02:4FCD
  4FDF  f1             POP AF                
  4FE0  f5             PUSH AF               
  4FE1  3009           JR NC,4FEC            
  4FE3  cd3f14         CALL 143F             
  4FE6  cdc90f         CALL 0FC9             
  4FE9  cc3214         CALL Z,1432           
L02_4FEC:      ; vient de 02:4FD5, 02:4FDD, 02:4FE1
  4FEC  cd3622         CALL 2236             
  4FEF  cd7a22         CALL 227A             
  4FF2  f1             POP AF                
  4FF3  f5             PUSH AF               
  4FF4  cd294d         CALL 4D29             
  4FF7  cd154f         CALL 4F15             
  4FFA  380e           JR C,500A             
  4FFC  20c6           JR NZ,4FC4            
  4FFE  f1             POP AF                
  4FFF  cdf321         CALL 21F3             
  5002  cb46           BIT 0,(HL)            
  5004  c4f321         CALL NZ,21F3          
  5007  c3fa59         JP 59FA               

L02_500A:      ; vient de 02:4FFA
  500A  cdb621         CALL 21B6             
  500D  cdcc21         CALL 21CC             
  5010  df             RST 18                
  5011  cd4022         CALL 2240             
  5014  cd624f         CALL 4F62             
  5017  cdc063         CALL 63C0             
  501A  cdfb16         CALL 16FB             
  501D  cdcc21         CALL 21CC             
  5020  189b           JR 4FBD               

L02_5022:      ; calcul de ==, 2 arguments ; calcul de ≠, 2 arguments ; vient de 02:4D8F, 02:4D94
  5022  fe50           CP 50                 
  5024  f5             PUSH AF               
  5025  79             LD A,C                
  5026  b7             OR A                  
  5027  201a           JR NZ,5043            
  5029  cd1910         CALL 1019             
L02_502C:      ; vient de 02:504D
  502C  200a           JR NZ,5038            
  502E  f1             POP AF                
L02_502F:      ; utilisée seulement par du calcul de == ; vient de 02:5072
  502F  f5             PUSH AF               
  5030  cd2112         CALL 1221             ; _OP1SET0
  5033  f1             POP AF                
  5034  c0             RET NZ                
  5035  1806           JR 503D               

L02_5037:      ; utilisée seulement par du calcul de == ; vient de 02:5079
  5037  f5             PUSH AF               
L02_5038:      ; vient de 02:502C
  5038  cd2112         CALL 1221             ; _OP1SET0
  503B  f1             POP AF                
  503C  c8             RET Z                 
L02_503D:      ; vient de 02:5035
  503D  3e10           LD A,10               
  503F  328cc0         LD (C08C),A           ; _OP1M
  5042  c9             RET                   

L02_5043:      ; vient de 02:5027
  5043  fe11           CP 11                 
  5045  2008           JR NZ,504F            
  5047  cd0040         CALL 4000             
  504A  cd5b14         CALL 145B             
  504D  18dd           JR 502C               

L02_504F:      ; vient de 02:5045
  504F  fe66           CP 66                 
  5051  202b           JR NZ,507E            
L02_5053:      ; vient de 02:5080
  5053  cdb257         CALL 57B2             
  5056  c2b80e         JP NZ,0EB8            
  5059  ed53c8c0       LD (C0C8),DE          ; _OP6+8
L02_505D:      ; vient de 02:506F
  505D  cdf771         CALL 71F7             
  5060  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  5064  cd2d72         CALL 722D             
  5067  cd1910         CALL 1019             
  506A  200c           JR NZ,5078            
  506C  cd7972         CALL 7279             
  506F  20ec           JR NZ,505D            
L02_5071:      ; vient de 02:50B1, 02:50C5
  5071  f1             POP AF                
  5072  cd2f50         CALL 502F             
L02_5075:      ; vient de 02:507C
  5075  c3fd59         JP 59FD               

L02_5078:      ; vient de 02:506A, 02:50AA, 02:50BE, 02:50E4
  5078  f1             POP AF                
  5079  cd3750         CALL 5037             
  507C  18f7           JR 5075               

L02_507E:      ; vient de 02:5051
  507E  fe22           CP 22                 
  5080  28d1           JR Z,5053             
  5082  cdfb16         CALL 16FB             
  5085  fe77           CP 77                 
  5087  202a           JR NZ,50B3            
L02_5089:      ; vient de 02:50B5
  5089  cdb257         CALL 57B2             
  508C  c2b80e         JP NZ,0EB8            
  508F  ed53c8c0       LD (C0C8),DE          ; _OP6+8
L02_5093:      ; vient de 02:50AF
  5093  cdf771         CALL 71F7             
  5096  cd9c22         CALL 229C             
  5099  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  509D  cdec36         CALL 36EC             
  50A0  eb             EX DE,HL              
  50A1  cdff71         CALL 71FF             
  50A4  cd0040         CALL 4000             
  50A7  cd5b14         CALL 145B             
  50AA  20cc           JR NZ,5078            
  50AC  cd7972         CALL 7279             
  50AF  20e2           JR NZ,5093            
  50B1  18be           JR 5071               

L02_50B3:      ; vient de 02:5087
  50B3  fe33           CP 33                 
  50B5  28d2           JR Z,5089             
  50B7  fecc           CP CC                 
  50B9  202e           JR NZ,50E9            
  50BB  cdb257         CALL 57B2             
  50BE  20b8           JR NZ,5078            
  50C0  42             LD B,D                
  50C1  4b             LD C,E                
  50C2  03             INC BC                
L02_50C3:      ; vient de 02:50E7
  50C3  78             LD A,B                
  50C4  b1             OR C                  
  50C5  28aa           JR Z,5071             
  50C7  c5             PUSH BC               
  50C8  cdf836         CALL 36F8             
  50CB  cdce18         CALL 18CE             ; _inc_ptr_ahl
  50CE  cdfe36         CALL 36FE             
  50D1  cd211c         CALL 1C21             ; _GETB_AHL
  50D4  f5             PUSH AF               
  50D5  cdec36         CALL 36EC             
  50D8  cdce18         CALL 18CE             ; _inc_ptr_ahl
  50DB  cdda36         CALL 36DA             
  50DE  cd8018         CALL 1880             ; _load_ram_ahl
  50E1  f1             POP AF                
  50E2  c1             POP BC                
  50E3  be             CP (HL)               
  50E4  2092           JR NZ,5078            
  50E6  0b             DEC BC                
  50E7  18da           JR 50C3               

L02_50E9:      ; vient de 02:50B9
  50E9  c1             POP BC                
  50EA  cd2d17         CALL 172D             
  50ED  fe55           CP 55                 
  50EF  cacc4e         JP Z,4ECC             
  50F2  fe44           CP 44                 
  50F4  cacc4e         JP Z,4ECC             
  50F7  fe15           CP 15                 
L02_50F9:      ; vient de 02:5103
  50F9  caa94f         JP Z,4FA9             
  50FC  fe51           CP 51                 
L02_50FE:      ; vient de 02:5107
  50FE  caa04f         JP Z,4FA0             
  5101  fe04           CP 04                 
  5103  28f4           JR Z,50F9             
  5105  fe40           CP 40                 
  5107  28f5           JR Z,50FE             
L02_5109:      ; vient de 02:5150
  5109  c3b00e         JP 0EB0               

L02_510C:      ; calcul de ^, 2 arguments ; vient de 02:4D85
  510C  79             LD A,C                
  510D  b7             OR A                  
  510E  2004           JR NZ,5114            
  5110  cdfe39         CALL 39FE             ; _YTOX
  5113  c9             RET                   

L02_5114:      ; vient de 02:510E
  5114  fe60           CP 60                 
  5116  caf47d         JP Z,7DF4             
  5119  fe70           CP 70                 
  511B  caf17d         JP Z,7DF1             
  511E  217244         LD HL,4472            
L02_5121:      ; vient de 02:5142
  5121  fe11           CP 11                 
  5123  2809           JR Z,512E             
  5125  fe10           CP 10                 
  5127  2006           JR NZ,512F            
  5129  e5             PUSH HL               
  512A  cd1c12         CALL 121C             ; _OP2SET0
L02_512D:      ; vient de 02:513B
  512D  e1             POP HL                
L02_512E:      ; vient de 02:5123
  512E  e9             JP (HL)               

L02_512F:      ; vient de 02:5127
  512F  fe01           CP 01                 
  5131  c29d4e         JP NZ,4E9D            
  5134  e5             PUSH HL               
  5135  cd1212         CALL 1212             ; _OP4SET0
  5138  cd8d22         CALL 228D             
  513B  18f0           JR 512D               

L02_513D:      ; calcul de ˣ√, 2 arguments ; vient de 02:4D8A
  513D  79             LD A,C                
  513E  b7             OR A                  
  513F  216644         LD HL,4466            
  5142  20dd           JR NZ,5121            
  5144  cd0437         CALL 3704             
  5147  c9             RET                   

L02_5148:      ; calcul de round, 2 arguments ; vient de 02:4D99
  5148  79             LD A,C                
  5149  f5             PUSH AF               
  514A  b7             OR A                  
  514B  cc1e11         CALL Z,111E           ; _OP2TOOP1
  514E  e60f           AND 0F                
  5150  20b7           JR NZ,5109            
  5152  cd7614         CALL 1476             
  5155  c29c0e         JP NZ,0E9C            
  5158  ed5b8ac0       LD DE,(C08A)          ; _OP1EXPM
  515C  2102fc         LD HL,FC02            
  515F  b7             OR A                  
  5160  ed52           SBC HL,DE             
  5162  380b           JR C,516F             
  5164  cdca10         CALL 10CA             ; _OP1TOOP2
  5167  cdda3c         CALL 3CDA             ; _CONVOP1
  516A  210b00         LD HL,000B            
  516D  ed52           SBC HL,DE             
L02_516F:      ; vient de 02:5162
  516F  da9c0e         JP C,0E9C             
  5172  d5             PUSH DE               
  5173  cde910         CALL 10E9             ; _OP3TOOP1
  5176  d1             POP DE                
  5177  53             LD D,E                
  5178  f1             POP AF                
  5179  b7             OR A                  
  517A  2004           JR NZ,5180            
  517C  cd0a37         CALL 370A             
  517F  c9             RET                   

L02_5180:      ; vient de 02:517A
  5180  d5             PUSH DE               
  5181  fe10           CP 10                 
  5183  2008           JR NZ,518D            
  5185  cde321         CALL 21E3             
  5188  d1             POP DE                
  5189  cd1037         CALL 3710             
  518C  c9             RET                   

L02_518D:      ; vient de 02:5183, 02:5F4B
  518D  fe60           CP 60                 
  518F  2009           JR NZ,519A            
  5191  cd2458         CALL 5824             
L02_5194:      ; vient de 02:51A1, 02:51AA, 02:51B3
  5194  f1             POP AF                
  5195  cda679         CALL 79A6             
  5198  1858           JR 51F2               

L02_519A:      ; vient de 02:518F
  519A  fe70           CP 70                 
  519C  2005           JR NZ,51A3            
  519E  cd2158         CALL 5821             
  51A1  18f1           JR 5194               

L02_51A3:      ; vient de 02:519C
  51A3  fe20           CP 20                 
  51A5  2005           JR NZ,51AC            
  51A7  cd4158         CALL 5841             
  51AA  18e8           JR 5194               

L02_51AC:      ; vient de 02:51A5
  51AC  fe30           CP 30                 
  51AE  2005           JR NZ,51B5            
  51B0  cd3e58         CALL 583E             
  51B3  18df           JR 5194               

L02_51B5:      ; vient de 02:51AE
  51B5  cdaa10         CALL 10AA             ; _OP1TOOP3
  51B8  cd1e11         CALL 111E             ; _OP2TOOP1
  51BB  0612           LD B,12               
  51BD  d1             POP DE                
  51BE  cb7a           BIT 7,D               
  51C0  ca9d4e         JP Z,4E9D             
  51C3  cd4812         CALL 1248             
  51C6  cde910         CALL 10E9             ; _OP3TOOP1
  51C9  c34155         JP 5541               

L02_51CC:      ; calcul de cross, 2 arguments ; vient de 02:4DA3
  51CC  79             LD A,C                
  51CD  fe22           CP 22                 
  51CF  2024           JR NZ,51F5            
L02_51D1:      ; vient de 02:51F8
  51D1  cdb257         CALL 57B2             
  51D4  19             ADD HL,DE             
  51D5  2e03           LD L,03               
  51D7  7a             LD A,D                
  51D8  fe02           CP 02                 
  51DA  3826           JR C,5202             
  51DC  fe04           CP 04                 
  51DE  3022           JR NC,5202            
  51E0  7c             LD A,H                
  51E1  fe02           CP 02                 
  51E3  381d           JR C,5202             
  51E5  fe04           CP 04                 
  51E7  3019           JR NC,5202            
  51E9  22c8c0         LD (C0C8),HL          ; _OP6+8
  51EC  cd4a58         CALL 584A             
  51EF  cd4e74         CALL 744E             
L02_51F2:      ; vient de 02:5198, 02:524D, 02:5279
  51F2  c3fa59         JP 59FA               

L02_51F5:      ; vient de 02:51CF
  51F5  cd0865         CALL 6508             
  51F8  28d7           JR Z,51D1             
  51FA  181e           JR 521A               

L02_51FC:      ; vient de 02:5A22, 02:5A61
  51FC  cd0858         CALL 5808             
L02_51FF:      ; vient de 02:5ECA, 02:5F8A, 02:5FDB
  51FF  7c             LD A,H                
  5200  bd             CP L                  
  5201  c8             RET Z                 
L02_5202:      ; 6 références
  5202  c3bc0e         JP 0EBC               

L02_5205:      ; calcul de dot, 2 arguments ; vient de 02:4DA8
  5205  79             LD A,C                
  5206  fe22           CP 22                 
  5208  200b           JR NZ,5215            
L02_520A:      ; vient de 02:5218
  520A  cdb257         CALL 57B2             
  520D  20f3           JR NZ,5202            
  520F  cd1074         CALL 7410             
  5212  c3fd59         JP 59FD               

L02_5215:      ; vient de 02:5208
  5215  cd0865         CALL 6508             
  5218  28f0           JR Z,520A             
L02_521A:      ; vient de 02:51FA, 02:5260
  521A  c3b00e         JP 0EB0               

L02_521D:      ; calcul de aug, 2 arguments ; vient de 02:4DAD
  521D  79             LD A,C                
  521E  fe66           CP 66                 
  5220  2814           JR Z,5236             
  5222  cdff64         CALL 64FF             
  5225  280c           JR Z,5233             
  5227  fe62           CP 62                 
  5229  280b           JR Z,5236             
  522B  47             LD B,A                
  522C  f611           OR 11                 
  522E  fe73           CP 73                 
  5230  78             LD A,B                
  5231  201c           JR NZ,524F            
L02_5233:      ; vient de 02:5225
  5233  cdfb16         CALL 16FB             
L02_5236:      ; vient de 02:5220, 02:5229
  5236  cdb257         CALL 57B2             
  5239  19             ADD HL,DE             
L02_523A:      ; vient de 02:56C1
  523A  7c             LD A,H                
  523B  ba             CP D                  
  523C  c2b80e         JP NZ,0EB8            
  523F  7d             LD A,L                
  5240  83             ADD A,E               
  5241  38bf           JR C,5202             
  5243  6f             LD L,A                
  5244  22c8c0         LD (C0C8),HL          ; _OP6+8
  5247  cd2c58         CALL 582C             
  524A  cd177b         CALL 7B17             
  524D  18a3           JR 51F2               

L02_524F:      ; vient de 02:5231
  524F  fe44           CP 44                 
  5251  2812           JR Z,5265             
  5253  cd2056         CALL 5620             
  5256  280a           JR Z,5262             
  5258  fe44           CP 44                 
  525A  2809           JR Z,5265             
  525C  f611           OR 11                 
  525E  fe55           CP 55                 
  5260  20b8           JR NZ,521A            
L02_5262:      ; vient de 02:5256
  5262  cdfb16         CALL 16FB             
L02_5265:      ; vient de 02:5251, 02:525A
  5265  cdb257         CALL 57B2             
  5268  19             ADD HL,DE             
  5269  19             ADD HL,DE             
  526A  22c8c0         LD (C0C8),HL          ; _OP6+8
  526D  cd7258         CALL 5872             
  5270  cd647b         CALL 7B64             
  5273  cd4022         CALL 2240             
  5276  cdf96b         CALL 6BF9             
  5279  c3f251         JP 51F2               

L02_527C:      ; calcul de Fill, 2 arguments ; vient de 02:4D9E
  527C  79             LD A,C                
  527D  fe06           CP 06                 
  527F  2015           JR NZ,5296            
L02_5281:      ; vient de 02:52FB
  5281  cd7a22         CALL 227A             
L02_5284:      ; vient de 02:532B, 02:5335
  5284  cd2265         CALL 6522             
L02_5287:      ; vient de 02:52F7
  5287  cd0858         CALL 5808             
  528A  cdc063         CALL 63C0             
  528D  cdec16         CALL 16EC             
  5290  cdb621         CALL 21B6             
  5293  c30b7b         JP 7B0B               

L02_5296:      ; vient de 02:527F
  5296  fe07           CP 07                 
  5298  c2f952         JP NZ,52F9            
L02_529B:      ; vient de 02:5300, 02:531E
  529B  cd4522         CALL 2245             
L02_529E:      ; vient de 02:5326, 02:5330, 02:533A
  529E  cd2265         CALL 6522             
  52A1  cddf16         CALL 16DF             
  52A4  cab00e         JP Z,0EB0             
  52A7  cd1e11         CALL 111E             ; _OP2TOOP1
  52AA  cdec16         CALL 16EC             
  52AD  2283d2         LD (D283),HL          
  52B0  eb             EX DE,HL              
  52B1  78             LD A,B                
  52B2  cd1c37         CALL 371C             
  52B5  cd2237         CALL 3722             
  52B8  cd943d         CALL 3D94             
  52BB  ed53c0c0       LD (C0C0),DE          ; _OP6
  52BF  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  52C3  cd7e10         CALL 107E             ; _OP1TOOP4
  52C6  2189c0         LD HL,C089            ; adresse de _OP1
  52C9  cb86           RES 0,(HL)            
  52CB  cdf616         CALL 16F6             
  52CE  2802           JR Z,52D2             
  52D0  cbc6           SET 0,(HL)            
L02_52D2:      ; vient de 02:52CE
  52D2  cd981f         CALL 1F98             
  52D5  3a89c0         LD A,(C089)           ; _OP1
  52D8  47             LD B,A                
  52D9  e61e           AND 1E                
  52DB  fe04           CP 04                 
  52DD  f5             PUSH AF               
  52DE  ed5bc0c0       LD DE,(C0C0)          ; _OP6
  52E2  cd5e3d         CALL 3D5E             
  52E5  cd523d         CALL 3D52             
  52E8  0e00           LD C,00               
  52EA  cb40           BIT 0,B               
  52EC  2802           JR Z,52F0             
  52EE  0e01           LD C,01               
L02_52F0:      ; vient de 02:52EC
  52F0  cd8018         CALL 1880             ; _load_ram_ahl
  52F3  71             LD (HL),C             
  52F4  f1             POP AF                
  52F5  2816           JR Z,530D             
  52F7  188e           JR 5287               

L02_52F9:      ; vient de 02:5298
  52F9  fe02           CP 02                 
  52FB  ca8152         JP Z,5281             
  52FE  fe03           CP 03                 
  5300  ca9b52         JP Z,529B             
  5303  fe04           CP 04                 
  5305  2015           JR NZ,531C            
  5307  cd4522         CALL 2245             
L02_530A:      ; vient de 02:533F
  530A  cd2265         CALL 6522             
L02_530D:      ; vient de 02:52F5
  530D  cd0858         CALL 5808             
  5310  cdc063         CALL 63C0             
  5313  cd1456         CALL 5614             
  5316  cdb621         CALL 21B6             
  5319  c3756b         JP 6B75               

L02_531C:      ; vient de 02:5305
  531C  fe05           CP 05                 
  531E  ca9b52         JP Z,529B             
  5321  cdfb16         CALL 16FB             
  5324  fe16           CP 16                 
  5326  ca9e52         JP Z,529E             
  5329  fe17           CP 17                 
  532B  ca8452         JP Z,5284             
  532E  fe12           CP 12                 
  5330  ca9e52         JP Z,529E             
  5333  fe13           CP 13                 
  5335  ca8452         JP Z,5284             
  5338  fe14           CP 14                 
  533A  ca9e52         JP Z,529E             
  533D  fe15           CP 15                 
  533F  ca0a53         JP Z,530A             
  5342  c3b00e         JP 0EB0               

L02_5345:      ; vient de 02:53A4
  5345  cdb257         CALL 57B2             
  5348  19             ADD HL,DE             
  5349  19             ADD HL,DE             
  534A  dac40e         JP C,0EC4             
  534D  22c8c0         LD (C0C8),HL          ; _OP6+8
  5350  cd601f         CALL 1F60             
  5353  eb             EX DE,HL              
  5354  78             LD A,B                
  5355  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5358  cdce18         CALL 18CE             ; _inc_ptr_ahl
  535B  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  535E  cdf836         CALL 36F8             
  5361  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5364  cdce18         CALL 18CE             ; _inc_ptr_ahl
  5367  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  536A  2ac0c0         LD HL,(C0C0)          ; _OP6
  536D  af             XOR A                 
  536E  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5371  cd643d         CALL 3D64             ; _mm_ldir
  5374  cdec36         CALL 36EC             
  5377  cdce18         CALL 18CE             ; _inc_ptr_ahl
  537A  cdce18         CALL 18CE             ; _inc_ptr_ahl
  537D  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  5380  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  5383  af             XOR A                 
  5384  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  5387  cd643d         CALL 3D64             ; _mm_ldir
  538A  cddf10         CALL 10DF             ; _OP4TOOP1
  538D  c3fd59         JP 59FD               

L02_5390:      ; vient de 02:53CA, 02:53F3
  5390  cd4a57         CALL 574A             
  5393  c2b80e         JP NZ,0EB8            
  5396  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  539A  b7             OR A                  
  539B  c9             RET                   

L02_539C:      ; calcul de +, 2 arguments ; vient de 02:4D71
  539C  79             LD A,C                
  539D  b7             OR A                  
  539E  2002           JR NZ,53A2            
  53A0  f7             RST 30                
  53A1  c9             RET                   

L02_53A2:      ; vient de 02:539E
  53A2  fecc           CP CC                 
  53A4  289f           JR Z,5345             
  53A6  37             SCF                   
L02_53A7:      ; vient de 02:5400
  53A7  f5             PUSH AF               
  53A8  fe01           CP 01                 
  53AA  200d           JR NZ,53B9            
  53AC  cd1212         CALL 1212             ; _OP4SET0
  53AF  cd8d22         CALL 228D             
L02_53B2:      ; vient de 02:53C0, 02:53C4
  53B2  f1             POP AF                
  53B3  da0340         JP C,4003             
  53B6  c30040         JP 4000               

L02_53B9:      ; vient de 02:53AA
  53B9  fe10           CP 10                 
  53BB  2005           JR NZ,53C2            
  53BD  cd1c12         CALL 121C             ; _OP2SET0
  53C0  18f0           JR 53B2               

L02_53C2:      ; vient de 02:53BB
  53C2  fe11           CP 11                 
  53C4  28ec           JR Z,53B2             
  53C6  fe66           CP 66                 
  53C8  201a           JR NZ,53E4            
L02_53CA:      ; vient de 02:53EB
  53CA  cd9053         CALL 5390             
  53CD  2806           JR Z,53D5             
  53CF  eb             EX DE,HL              
  53D0  cd2c58         CALL 582C             
  53D3  1803           JR 53D8               

L02_53D5:      ; vient de 02:53CD, 02:53F6
  53D5  cd4022         CALL 2240             
L02_53D8:      ; vient de 02:53D3, 02:53FC
  53D8  f1             POP AF                
  53D9  f5             PUSH AF               
  53DA  dcb872         CALL C,72B8           
  53DD  f1             POP AF                
  53DE  d4b472         CALL NC,72B4          
  53E1  c3fa59         JP 59FA               

L02_53E4:      ; vient de 02:53C8
  53E4  fe22           CP 22                 
  53E6  280b           JR Z,53F3             
  53E8  cdfc64         CALL 64FC             
  53EB  28dd           JR Z,53CA             
  53ED  cd0865         CALL 6508             
  53F0  c29c4e         JP NZ,4E9C            
L02_53F3:      ; vient de 02:53E6
  53F3  cd9053         CALL 5390             
  53F6  28dd           JR Z,53D5             
  53F8  6a             LD L,D                
  53F9  cd4a58         CALL 584A             
  53FC  18da           JR 53D8               

L02_53FE:      ; calcul de -, 2 arguments ; vient de 02:4D76
  53FE  79             LD A,C                
  53FF  b7             OR A                  
  5400  20a5           JR NZ,53A7            
  5402  cd8c39         CALL 398C             ; _FPSUB
  5405  c9             RET                   

L02_5406:      ; calcul de *, 2 arguments ; vient de 02:4D7B
  5406  79             LD A,C                
  5407  b7             OR A                  
  5408  2002           JR NZ,540C            
  540A  ef             RST 28                
  540B  c9             RET                   

L02_540C:      ; vient de 02:5408
  540C  fe01           CP 01                 
  540E  2009           JR NZ,5419            
  5410  cd1212         CALL 1212             ; _OP4SET0
  5413  cd8d22         CALL 228D             
L02_5416:      ; vient de 02:5420, 02:5424
  5416  c31540         JP 4015               

L02_5419:      ; vient de 02:540E
  5419  fe10           CP 10                 
  541B  2005           JR NZ,5422            
  541D  cd1c12         CALL 121C             ; _OP2SET0
  5420  18f4           JR 5416               

L02_5422:      ; vient de 02:541B
  5422  fe11           CP 11                 
  5424  28f0           JR Z,5416             
  5426  fe06           CP 06                 
  5428  281d           JR Z,5447             
  542A  fe60           CP 60                 
  542C  2005           JR NZ,5433            
L02_542E:      ; vient de 02:5490
  542E  cd3f14         CALL 143F             
  5431  1814           JR 5447               

L02_5433:      ; vient de 02:542C
  5433  cdfb16         CALL 16FB             
  5436  fe07           CP 07                 
  5438  2807           JR Z,5441             
  543A  fe70           CP 70                 
  543C  2039           JR NZ,5477            
L02_543E:      ; vient de 02:549B
  543E  cd3f14         CALL 143F             
L02_5441:      ; vient de 02:5438, 02:5497
  5441  cd1212         CALL 1212             ; _OP4SET0
L02_5444:      ; vient de 02:5475
  5444  cd8d22         CALL 228D             
L02_5447:      ; 7 références
  5447  3a89c0         LD A,(C089)           ; _OP1
  544A  e61e           AND 1E                
  544C  fe06           CP 06                 
  544E  2805           JR Z,5455             
  5450  cd4158         CALL 5841             
  5453  1803           JR 5458               

L02_5455:      ; vient de 02:544E
  5455  cd2458         CALL 5824             
L02_5458:      ; vient de 02:5453
  5458  cdf616         CALL 16F6             
  545B  f5             PUSH AF               
  545C  cca210         CALL Z,10A2           ; _OP3TOOP2
  545F  f1             POP AF                
  5460  2809           JR Z,546B             
  5462  cdf321         CALL 21F3             
  5465  cde321         CALL 21E3             
  5468  cd4022         CALL 2240             
L02_546B:      ; vient de 02:5460
  546B  af             XOR A                 
  546C  c33455         JP 5534               

L02_546F:      ; vient de 02:5481, 02:5485, 02:54A9, 02:54AD
  546F  cd3f14         CALL 143F             
  5472  cd8710         CALL 1087             ; _OP2TOOP4
  5475  18cd           JR 5444               

L02_5477:      ; vient de 02:543C
  5477  fe16           CP 16                 
  5479  28cc           JR Z,5447             
  547B  fe17           CP 17                 
  547D  28c8           JR Z,5447             
  547F  fe61           CP 61                 
  5481  28ec           JR Z,546F             
  5483  fe71           CP 71                 
  5485  28e8           JR Z,546F             
  5487  cd2d17         CALL 172D             
  548A  fe02           CP 02                 
  548C  28b9           JR Z,5447             
  548E  fe20           CP 20                 
  5490  289c           JR Z,542E             
  5492  cdfb16         CALL 16FB             
  5495  fe03           CP 03                 
  5497  28a8           JR Z,5441             
  5499  fe30           CP 30                 
  549B  28a1           JR Z,543E             
  549D  fe12           CP 12                 
  549F  ca4754         JP Z,5447             
  54A2  fe13           CP 13                 
  54A4  ca4754         JP Z,5447             
  54A7  fe21           CP 21                 
  54A9  28c4           JR Z,546F             
  54AB  fe31           CP 31                 
  54AD  28c0           JR Z,546F             
  54AF  cd2d17         CALL 172D             
  54B2  fe62           CP 62                 
  54B4  2818           JR Z,54CE             
  54B6  fe66           CP 66                 
  54B8  200b           JR NZ,54C5            
L02_54BA:      ; vient de 02:54C8, 02:7DC9
  54BA  cd1465         CALL 6514             
  54BD  cd2c58         CALL 582C             
L02_54C0:      ; vient de 02:54D5
  54C0  cde072         CALL 72E0             
  54C3  1872           JR 5537               

L02_54C5:      ; vient de 02:54B8
  54C5  cdfc64         CALL 64FC             
  54C8  28f0           JR Z,54BA             
  54CA  fe63           CP 63                 
  54CC  2009           JR NZ,54D7            
L02_54CE:      ; vient de 02:54B4, 02:54D9, 02:54DD
  54CE  cd1465         CALL 6514             
  54D1  6c             LD L,H                
  54D2  cd4a58         CALL 584A             
  54D5  18e9           JR 54C0               

L02_54D7:      ; vient de 02:54CC
  54D7  fe72           CP 72                 
  54D9  28f3           JR Z,54CE             
  54DB  fe73           CP 73                 
  54DD  28ef           JR Z,54CE             
  54DF  c39d4e         JP 4E9D               

L02_54E2:      ; calcul de /, 2 arguments ; vient de 02:4D80
  54E2  79             LD A,C                
  54E3  fe00           CP 00                 
  54E5  2004           JR NZ,54EB            
  54E7  cda439         CALL 39A4             ; _FPDIV
  54EA  c9             RET                   

L02_54EB:      ; vient de 02:54E5
  54EB  fe11           CP 11                 
  54ED  280a           JR Z,54F9             
  54EF  fe01           CP 01                 
  54F1  2009           JR NZ,54FC            
  54F3  cd1212         CALL 1212             ; _OP4SET0
  54F6  cd8d22         CALL 228D             
L02_54F9:      ; vient de 02:54ED, 02:5503
  54F9  c34d40         JP 404D               

L02_54FC:      ; vient de 02:54F1
  54FC  fe10           CP 10                 
  54FE  2005           JR NZ,5505            
  5500  cd1c12         CALL 121C             ; _OP2SET0
  5503  18f4           JR 54F9               

L02_5505:      ; vient de 02:54FE
  5505  fe20           CP 20                 
  5507  2811           JR Z,551A             
  5509  cdfb16         CALL 16FB             
  550C  fe21           CP 21                 
  550E  2807           JR Z,5517             
  5510  fe30           CP 30                 
  5512  2026           JR NZ,553A            
  5514  cd1c12         CALL 121C             ; _OP2SET0
L02_5517:      ; vient de 02:550E, 02:553C
  5517  cd9c22         CALL 229C             
L02_551A:      ; vient de 02:5507
  551A  cd3f14         CALL 143F             
  551D  cd4158         CALL 5841             
  5520  cdf616         CALL 16F6             
  5523  280b           JR Z,5530             
  5525  cdf321         CALL 21F3             
  5528  cde321         CALL 21E3             
  552B  cd4022         CALL 2240             
  552E  1803           JR 5533               

L02_5530:      ; vient de 02:5523
  5530  cda210         CALL 10A2             ; _OP3TOOP2
L02_5533:      ; vient de 02:552E
  5533  37             SCF                   
L02_5534:      ; vient de 02:546C
  5534  cdad79         CALL 79AD             
L02_5537:      ; vient de 02:54C3
  5537  c3fa59         JP 59FA               

L02_553A:      ; vient de 02:5512
  553A  fe31           CP 31                 
  553C  28d9           JR Z,5517             
  553E  c39d4e         JP 4E9D               

L02_5541:      ; vient de 02:51C9, 02:596E, 02:5A82, 02:5B78, 02:5CB9
  5541  cd2d17         CALL 172D             
  5544  fe04           CP 04                 
  5546  2808           JR Z,5550             
L02_5548:      ; vient de 02:5B29
  5548  cdfb16         CALL 16FB             
  554B  fe05           CP 05                 
  554D  c2b00e         JP NZ,0EB0            
L02_5550:      ; vient de 02:5546, 02:588C, 02:5B4A
  5550  78             LD A,B                
  5551  b7             OR A                  
  5552  f5             PUSH AF               
  5553  cdd957         CALL 57D9             
  5556  22c8c0         LD (C0C8),HL          ; _OP6+8
  5559  c2dd4e         JP NZ,4EDD            
  555C  c3e04e         JP 4EE0               

L02_555F:      ; calcul de der1, 2 arguments ; vient de 02:4DF8
  555F  fdcb0796       RES 2,(IY+7)          
  5563  1804           JR 5569               

L02_5565:      ; calcul de der2, 2 arguments ; vient de 02:4DFD
  5565  fdcb07d6       SET 2,(IY+7)          
L02_5569:      ; vient de 02:5563
  5569  fdcb075e       BIT 3,(IY+7)          
  556D  c2d90e         JP NZ,0ED9            
  5570  fdcb07de       SET 3,(IY+7)          
  5574  cd4522         CALL 2245             
  5577  cd4f22         CALL 224F             
  557A  d7             RST 10                
  557B  dac00e         JP C,0EC0             
  557E  cde910         CALL 10E9             ; _OP3TOOP1
L02_5581:      ; vient de 02:6290
  5581  217800         LD HL,0078            
  5584  cd2d22         CALL 222D             
  5587  cbbc           RES 7,H               
  5589  3e01           LD A,01               
  558B  32e1c9         LD (C9E1),A           
  558E  22e2c9         LD (C9E2),HL          
  5591  210000         LD HL,0000            
  5594  22e6c9         LD (C9E6),HL          
  5597  cd3839         CALL 3938             
  559A  cd1a17         CALL 171A             
  559D  cdb621         CALL 21B6             
  55A0  cda621         CALL 21A6             
  55A3  fdcb0756       BIT 2,(IY+7)          
  55A7  c4a621         CALL NZ,21A6          
  55AA  117800         LD DE,0078            
  55AD  cd0222         CALL 2202             
  55B0  cdf321         CALL 21F3             
  55B3  cdd121         CALL 21D1             
  55B6  df             RST 18                
  55B7  fdcb079e       RES 3,(IY+7)          
  55BB  cde910         CALL 10E9             ; _OP3TOOP1
  55BE  cdd716         CALL 16D7             
  55C1  c3b621         JP 21B6               

L02_55C4:      ; calcul de randM, 2 arguments ; vient de 02:4E02
  55C4  79             LD A,C                
  55C5  b7             OR A                  
  55C6  2061           JR NZ,5629            
  55C8  cd7d64         CALL 647D             
  55CB  f5             PUSH AF               
  55CC  cd1e11         CALL 111E             ; _OP2TOOP1
  55CF  cd7d64         CALL 647D             
  55D2  e1             POP HL                
  55D3  6b             LD L,E                
  55D4  cd384f         CALL 4F38             
  55D7  cd451f         CALL 1F45             
  55DA  cdc063         CALL 63C0             
  55DD  cd4022         CALL 2240             
  55E0  cd4f22         CALL 224F             
L02_55E3:      ; vient de 02:560C
  55E3  cd9b23         CALL 239B             
  55E6  cd2e37         CALL 372E             ; _RANDOM
  55E9  cdef11         CALL 11EF             ; _OP2SET1
  55EC  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  55EF  3601           LD (HL),01            
  55F1  23             INC HL                
  55F2  23             INC HL                
  55F3  3619           LD (HL),19            
  55F5  cdbc3f         CALL 3FBC             ; _FPMULT
  55F8  cd0a3a         CALL 3A0A             ; _INTGR
  55FB  cdef11         CALL 11EF             ; _OP2SET1
  55FE  3e90           LD A,90               
  5600  3297c0         LD (C097),A           ; _OP2M
  5603  cd8c39         CALL 398C             ; _FPSUB
  5606  cd4023         CALL 2340             
  5609  cd7272         CALL 7272             
  560C  20d5           JR NZ,55E3            
  560E  cdf321         CALL 21F3             
  5611  c3db21         JP 21DB               

L02_5614:      ; vient de 02:5313, 02:5643, 02:5649, 02:5667
  5614  cdec16         CALL 16EC             
  5617  cddf16         CALL 16DF             
  561A  cc9f19         CALL Z,199F           
  561D  c31e11         JP 111E               ; _OP2TOOP1

L02_5620:      ; vient de 02:4EC9, 02:5253, 02:5635
  5620  fe55           CP 55                 
  5622  c8             RET Z                 
  5623  fe45           CP 45                 
  5625  c8             RET Z                 
  5626  fe54           CP 54                 
  5628  c8             RET Z                 
L02_5629:      ; vient de 02:55C6, 02:569B
  5629  c3b00e         JP 0EB0               

L02_562C:      ; calcul de Sortx, 2 arguments ; vient de 02:4E2E, 02:5687
  562C  af             XOR A                 
  562D  32abc0         LD (C0AB),A           ; _OP4EXPM
L02_5630:      ; vient de 02:6176, 02:617E
  5630  79             LD A,C                
  5631  fe44           CP 44                 
  5633  2803           JR Z,5638             
  5635  cd2056         CALL 5620             
L02_5638:      ; vient de 02:5633
  5638  cd2265         CALL 6522             
  563B  3aa1c0         LD A,(C0A1)           ; _OP3EXPL
  563E  fe24           CP 24                 
  5640  caa40e         JP Z,0EA4             
  5643  cd1456         CALL 5614             
  5646  cd3f14         CALL 143F             
  5649  cd1456         CALL 5614             
  564C  cd3f14         CALL 143F             
  564F  cdb257         CALL 57B2             
  5652  c2b80e         JP NZ,0EB8            
  5655  ed53c8c0       LD (C0C8),DE          ; _OP6+8
  5659  3aabc0         LD A,(C0AB)           ; _OP4EXPM
  565C  b7             OR A                  
  565D  3e01           LD A,01               
  565F  281d           JR Z,567E             
  5661  cddf10         CALL 10DF             ; _OP4TOOP1
  5664  cd2265         CALL 6522             
  5667  cd1456         CALL 5614             
  566A  d7             RST 10                
  566B  eb             EX DE,HL              
  566C  78             LD A,B                
  566D  cd3a37         CALL 373A             
  5670  cd943d         CALL 3D94             
  5673  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  5676  cd0701         CALL 0107             
  5679  c2b80e         JP NZ,0EB8            
  567C  3e03           LD A,03               
L02_567E:      ; vient de 02:565F
  567E  cdc869         CALL 69C8             
  5681  c9             RET                   

L02_5682:      ; calcul de Sorty, 2 arguments ; vient de 02:4E33
  5682  c5             PUSH BC               
  5683  cd3f14         CALL 143F             
  5686  c1             POP BC                
  5687  18a3           JR 562C               

L02_5689:      ; calcul de pEval, 2 arguments ; vient de 02:4E07
  5689  79             LD A,C                
  568A  fe40           CP 40                 
  568C  2812           JR Z,56A0             
  568E  cdfb16         CALL 16FB             
  5691  fe41           CP 41                 
  5693  280b           JR Z,56A0             
  5695  fe51           CP 51                 
  5697  2807           JR Z,56A0             
  5699  fe50           CP 50                 
  569B  208c           JR NZ,5629            
  569D  cdee0f         CALL 0FEE             
L02_56A0:      ; vient de 02:568C, 02:5693, 02:5697
  56A0  df             RST 18                
  56A1  cde910         CALL 10E9             ; _OP3TOOP1
  56A4  cd0858         CALL 5808             
  56A7  cd4037         CALL 3740             
  56AA  cd705f         CALL 5F70             
  56AD  c3fd59         JP 59FD               

L02_56B0:      ; calcul de simult, 2 arguments ; vient de 02:4E0C
  56B0  cd4637         CALL 3746             
  56B3  79             LD A,C                
  56B4  fe62           CP 62                 
  56B6  2036           JR NZ,56EE            
L02_56B8:      ; vient de 02:56F3, 02:56F7, 02:56FB
  56B8  cdb257         CALL 57B2             
  56BB  19             ADD HL,DE             
  56BC  7c             LD A,H                
  56BD  bd             CP L                  
  56BE  c2bc0e         JP NZ,0EBC            
  56C1  cd3a52         CALL 523A             
L02_56C4:      ; vient de 00:38C0
  56C4  cd0858         CALL 5808             
  56C7  e5             PUSH HL               
  56C8  cd6c16         CALL 166C             
  56CB  2811           JR Z,56DE             
  56CD  e1             POP HL                
  56CE  e5             PUSH HL               
  56CF  e5             PUSH HL               
  56D0  cd3158         CALL 5831             
  56D3  eb             EX DE,HL              
  56D4  cd3657         CALL 5736             
  56D7  cd6b7b         CALL 7B6B             
  56DA  cd9a5f         CALL 5F9A             
  56DD  e1             POP HL                
L02_56DE:      ; vient de 02:56CB
  56DE  2e01           LD L,01               
  56E0  22c8c0         LD (C0C8),HL          ; _OP6+8
  56E3  e1             POP HL                
  56E4  6c             LD L,H                
  56E5  cd4a58         CALL 584A             
  56E8  cda776         CALL 76A7             
  56EB  c3fa59         JP 59FA               

L02_56EE:      ; vient de 02:56B6
  56EE  cdfb16         CALL 16FB             
  56F1  fe63           CP 63                 
  56F3  28c3           JR Z,56B8             
  56F5  fe72           CP 72                 
  56F7  28bf           JR Z,56B8             
  56F9  fe73           CP 73                 
  56FB  28bb           JR Z,56B8             
  56FD  c3b00e         JP 0EB0               

L02_5700:      ; vient de 02:5B5C, 02:5C79, 02:5CB6, 02:5CD8, 02:5CFA
  5700  78             LD A,B                
  5701  b7             OR A                  
  5702  f5             PUSH AF               
  5703  cd0858         CALL 5808             
  5706  22c8c0         LD (C0C8),HL          ; _OP6+8
  5709  cd131f         CALL 1F13             
  570C  cdc063         CALL 63C0             
  570F  c3e04e         JP 4EE0               

L02_5712:      ; vient de 02:5774, 02:57B9, 02:57C0, 02:5808, 02:5DED
  5712  d7             RST 10                
  5713  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5716  fe24           CP 24                 
  5718  c0             RET NZ                
  5719  fdcb0766       BIT 4,(IY+7)          
  571D  2817           JR Z,5736             
  571F  fdcb075e       BIT 3,(IY+7)          
  5723  2811           JR Z,5736             
  5725  c5             PUSH BC               
  5726  d5             PUSH DE               
  5727  e5             PUSH HL               
  5728  ed5be4c9       LD DE,(C9E4)          
  572C  2a8cc0         LD HL,(C08C)          ; _OP1M
  572F  b7             OR A                  
  5730  ed52           SBC HL,DE             
  5732  e1             POP HL                
  5733  d1             POP DE                
  5734  c1             POP BC                
  5735  d8             RET C                 
L02_5736:      ; 8 références
  5736  3a7dd2         LD A,(D27D)           
  5739  b7             OR A                  
  573A  2805           JR Z,5741             
  573C  2280d2         LD (D280),HL          
  573F  1803           JR 5744               

L02_5741:      ; vient de 02:573A
  5741  227ed2         LD (D27E),HL          
L02_5744:      ; vient de 02:573F
  5744  3c             INC A                 
  5745  327dd2         LD (D27D),A           
  5748  af             XOR A                 
  5749  c9             RET                   

L02_574A:      ; vient de 02:4ECF, 02:5390
  574A  cdc057         CALL 57C0             
  574D  e5             PUSH HL               
  574E  200c           JR NZ,575C            
  5750  3a89c0         LD A,(C089)           ; _OP1
  5753  cdf616         CALL 16F6             
  5756  2007           JR NZ,575F            
  5758  e601           AND 01                
  575A  2807           JR Z,5763             
L02_575C:      ; vient de 02:574E, 02:5761
  575C  37             SCF                   
  575D  1811           JR 5770               

L02_575F:      ; vient de 02:5756
  575F  e601           AND 01                
  5761  28f9           JR Z,575C             
L02_5763:      ; vient de 02:575A
  5763  cdec36         CALL 36EC             
  5766  cd3a37         CALL 373A             
  5769  af             XOR A                 
  576A  327dd2         LD (D27D),A           
  576D  cd7e10         CALL 107E             ; _OP1TOOP4
L02_5770:      ; vient de 02:575D
  5770  f5             PUSH AF               
  5771  cde910         CALL 10E9             ; _OP3TOOP1
  5774  cd1257         CALL 5712             
  5777  2011           JR NZ,578A            
  5779  f1             POP AF                
  577A  302b           JR NC,57A7            
  577C  3a89c0         LD A,(C089)           ; _OP1
  577F  cdf616         CALL 16F6             
  5782  200b           JR NZ,578F            
  5784  e601           AND 01                
  5786  2034           JR NZ,57BC            
  5788  1809           JR 5793               

L02_578A:      ; vient de 02:5777
  578A  f1             POP AF                
  578B  301a           JR NC,57A7            
  578D  182d           JR 57BC               

L02_578F:      ; vient de 02:5782
  578F  e601           AND 01                
  5791  2829           JR Z,57BC             
L02_5793:      ; vient de 02:5788
  5793  cdc063         CALL 63C0             
  5796  f5             PUSH AF               
  5797  e5             PUSH HL               
  5798  217dd2         LD HL,D27D            
  579B  35             DEC (HL)              
  579C  2a80d2         LD HL,(D280)          
  579F  227ed2         LD (D27E),HL          
  57A2  cd7e10         CALL 107E             ; _OP1TOOP4
  57A5  d1             POP DE                
  57A6  c1             POP BC                
L02_57A7:      ; vient de 02:577A, 02:578B
  57A7  af             XOR A                 
L02_57A8:      ; vient de 02:57BE
  57A8  f5             PUSH AF               
  57A9  cd0b58         CALL 580B             
  57AC  f1             POP AF                
  57AD  d1             POP DE                
  57AE  b7             OR A                  
  57AF  ed52           SBC HL,DE             
  57B1  c9             RET                   

L02_57B2:      ; 13 références
  57B2  cdc057         CALL 57C0             
  57B5  e5             PUSH HL               
  57B6  cde910         CALL 10E9             ; _OP3TOOP1
  57B9  cd1257         CALL 5712             
L02_57BC:      ; vient de 02:5786, 02:578D, 02:5791
  57BC  3e01           LD A,01               
  57BE  18e8           JR 57A8               

L02_57C0:      ; vient de 02:574A, 02:57B2
  57C0  cd1257         CALL 5712             
  57C3  eb             EX DE,HL              
  57C4  78             LD A,B                
  57C5  cdda36         CALL 36DA             
  57C8  cd943d         CALL 3D94             
  57CB  7a             LD A,D                
  57CC  b3             OR E                  
  57CD  cabc0e         JP Z,0EBC             
  57D0  cdec36         CALL 36EC             
  57D3  eb             EX DE,HL              
  57D4  47             LD B,A                
  57D5  22c4c0         LD (C0C4),HL          ; _OP6+4
  57D8  c9             RET                   

L02_57D9:      ; 9 références
  57D9  cd7e10         CALL 107E             ; _OP1TOOP4
  57DC  cd0858         CALL 5808             
  57DF  13             INC DE                
  57E0  c0             RET NZ                
  57E1  3a89c0         LD A,(C089)           ; _OP1
  57E4  cdf616         CALL 16F6             
  57E7  2005           JR NZ,57EE            
  57E9  e601           AND 01                
  57EB  2808           JR Z,57F5             
  57ED  c9             RET                   

L02_57EE:      ; vient de 02:57E7
  57EE  e601           AND 01                
  57F0  2003           JR NZ,57F5            
  57F2  c601           ADD A,01              
  57F4  c9             RET                   

L02_57F5:      ; vient de 02:57EB, 02:57F0
  57F5  cdef18         CALL 18EF             ; _dec_ptr_dbe
  57F8  78             LD A,B                
  57F9  32dec0         LD (C0DE),A           
  57FC  ed53dfc0       LD (C0DF),DE          
  5800  af             XOR A                 
  5801  327dd2         LD (D27D),A           
  5804  c9             RET                   

L02_5805:      ; vient de 00:3944, 02:4CED, 02:5FD8, 02:639D
  5805  d7             RST 10                
  5806  1803           JR 580B               

L02_5808:      ; 23 références
  5808  cd1257         CALL 5712             
L02_580B:      ; vient de 02:57A9, 02:5806
  580B  eb             EX DE,HL              
  580C  78             LD A,B                
  580D  cdfe36         CALL 36FE             
  5810  cd943d         CALL 3D94             
  5813  7a             LD A,D                
  5814  b3             OR E                  
  5815  cabc0e         JP Z,0EBC             
  5818  cdf836         CALL 36F8             
  581B  eb             EX DE,HL              
  581C  47             LD B,A                
  581D  22c0c0         LD (C0C0),HL          ; _OP6
  5820  c9             RET                   

L02_5821:      ; vient de 02:519E, 02:5B05
  5821  cdfb16         CALL 16FB             
L02_5824:      ; 6 références
  5824  cdd957         CALL 57D9             
  5827  22c8c0         LD (C0C8),HL          ; _OP6+8
  582A  2821           JR Z,584D             
L02_582C:      ; 10 références
  582C  cd3158         CALL 5831             
  582F  181c           JR 584D               

L02_5831:      ; vient de 02:56D0, 02:582C, 02:5A2C, 02:6457, 02:7E46
  5831  cdf616         CALL 16F6             
  5834  f5             PUSH AF               
  5835  cc451f         CALL Z,1F45           
  5838  f1             POP AF                
  5839  c4521f         CALL NZ,1F52          
  583C  181d           JR 585B               

L02_583E:      ; vient de 02:51B0, 02:5B10, 02:5D5A
  583E  cdfb16         CALL 16FB             
L02_5841:      ; 8 références
  5841  cdd957         CALL 57D9             
  5844  22c8c0         LD (C0C8),HL          ; _OP6+8
  5847  2804           JR Z,584D             
  5849  6c             LD L,H                
L02_584A:      ; vient de 02:51EC, 02:53F9, 02:54D2, 02:56E5
  584A  cd5058         CALL 5850             
L02_584D:      ; vient de 02:582A, 02:582F, 02:5847, 02:5865, 02:5870
  584D  c34022         JP 2240               

L02_5850:      ; vient de 02:584A, 02:5D96
  5850  cdf616         CALL 16F6             
  5853  f5             PUSH AF               
  5854  ccd51e         CALL Z,1ED5           
  5857  f1             POP AF                
  5858  c4021f         CALL NZ,1F02          
L02_585B:      ; vient de 02:583C, 02:587D, 02:5E5B
  585B  cdc063         CALL 63C0             
  585E  c9             RET                   

L02_585F:      ; vient de 02:5B2C, 02:5C16, 02:5C31, 02:5D38, 02:609B
  585F  cdd957         CALL 57D9             
  5862  22c8c0         LD (C0C8),HL          ; _OP6+8
  5865  28e6           JR Z,584D             
  5867  cd7258         CALL 5872             
  586A  cd647b         CALL 7B64             
  586D  cd9a5f         CALL 5F9A             
  5870  18db           JR 584D               

L02_5872:      ; 8 références
  5872  cdf616         CALL 16F6             
  5875  f5             PUSH AF               
  5876  cc131f         CALL Z,1F13           
  5879  f1             POP AF                
  587A  c43a1f         CALL NZ,1F3A          
  587D  18dc           JR 585B               

L02_587F:      ; conversion d'unités de chaque élément d'une liste ; vient de 00:38DE
  587F  2228ce         LD (CE28),HL          
  5882  217dd2         LD HL,D27D            
  5885  3600           LD (HL),00            
  5887  cd2d17         CALL 172D             
  588A  06da           LD B,DA               
  588C  c35055         JP 5550               

L02_588F:      ; calcule une fonction ou un opérateur à 1 argument ; 19 références
  588F  217dd2         LD HL,D27D            
  5892  3600           LD (HL),00            
  5894  cd2d17         CALL 172D             
L02_5897:      ; vient de 00:38E4, 02:4EED, 02:7A1F, 02:7DD7
  5897  f5             PUSH AF               
  5898  cdd10f         CALL 0FD1             
  589B  c1             POP BC                
  589C  fe01           CP 01                 
  589E  f5             PUSH AF               
  589F  78             LD A,B                
  58A0  feda           CP DA                 
  58A2  200b           JR NZ,58AF            
  58A4  f1             POP AF                
  58A5  d2b00e         JP NC,0EB0            
  58A8  2a28ce         LD HL,(CE28)          
  58AB  cd4c37         CALL 374C             
  58AE  c9             RET                   

L02_58AF:      ; vient de 02:58A2
  58AF  fea8           CP A8                 
  58B1  200c           JR NZ,58BF            
  58B3  f1             POP AF                
  58B4  f5             PUSH AF               
  58B5  dc5237         CALL C,3752           ; _LOGXP
  58B8  f1             POP AF                
  58B9  d8             RET C                 
  58BA  ca4443         JP Z,4344             
  58BD  185f           JR 591E               

L02_58BF:      ; vient de 02:58B1
  58BF  fea9           CP A9                 
  58C1  200c           JR NZ,58CF            
  58C3  f1             POP AF                
  58C4  f5             PUSH AF               
  58C5  dc5837         CALL C,3758           ; _TENX
  58C8  f1             POP AF                
  58C9  d8             RET C                 
  58CA  ca2444         JP Z,4424             
  58CD  184f           JR 591E               

L02_58CF:      ; vient de 02:58C1
  58CF  fea6           CP A6                 
  58D1  200c           JR NZ,58DF            
  58D3  f1             POP AF                
  58D4  f5             PUSH AF               
  58D5  dc5e37         CALL C,375E           ; _LNXP
  58D8  f1             POP AF                
  58D9  d8             RET C                 
  58DA  ca2643         JP Z,4326             
  58DD  183f           JR 591E               

L02_58DF:      ; vient de 02:58D1
  58DF  fea7           CP A7                 
  58E1  200c           JR NZ,58EF            
  58E3  f1             POP AF                
  58E4  f5             PUSH AF               
  58E5  dcf239         CALL C,39F2           ; _ETOX
  58E8  f1             POP AF                
  58E9  d8             RET C                 
  58EA  ca3944         JP Z,4439             
  58ED  181a           JR 5909               

L02_58EF:      ; vient de 02:58E1
  58EF  fecc           CP CC                 
  58F1  2008           JR NZ,58FB            
  58F3  f1             POP AF                
  58F4  d2b00e         JP NC,0EB0            
  58F7  cd6437         CALL 3764             
  58FA  c9             RET                   

L02_58FB:      ; vient de 02:58F1
  58FB  feaa           CP AA                 
  58FD  2011           JR NZ,5910            
  58FF  f1             POP AF                
  5900  f5             PUSH AF               
  5901  dc6a37         CALL C,376A           ; _SIN
  5904  f1             POP AF                
  5905  d8             RET C                 
  5906  ca2741         JP Z,4127             
L02_5909:      ; vient de 02:58ED, 02:592E
  5909  fe06           CP 06                 
  590B  2061           JR NZ,596E            
  590D  c3945e         JP 5E94               

L02_5910:      ; vient de 02:58FD
  5910  feab           CP AB                 
  5912  200c           JR NZ,5920            
  5914  f1             POP AF                
  5915  f5             PUSH AF               
  5916  dc7037         CALL C,3770           ; _ASIN
  5919  f1             POP AF                
  591A  d8             RET C                 
  591B  cadf41         JP Z,41DF             
L02_591E:      ; vient de 02:58BD, 02:58CD, 02:58DD
  591E  184e           JR 596E               

L02_5920:      ; vient de 02:5912
  5920  feac           CP AC                 
  5922  200c           JR NZ,5930            
  5924  f1             POP AF                
  5925  f5             PUSH AF               
  5926  dc7637         CALL C,3776           ; _COS
  5929  f1             POP AF                
  592A  d8             RET C                 
  592B  ca2a41         JP Z,412A             
  592E  18d9           JR 5909               

L02_5930:      ; vient de 02:5922
  5930  fead           CP AD                 
  5932  200c           JR NZ,5940            
  5934  f1             POP AF                
  5935  f5             PUSH AF               
  5936  dc7c37         CALL C,377C           ; _ACOSP
  5939  f1             POP AF                
  593A  d8             RET C                 
  593B  cadb41         JP Z,41DB             
  593E  182e           JR 596E               

L02_5940:      ; vient de 02:5932
  5940  feae           CP AE                 
  5942  200c           JR NZ,5950            
  5944  f1             POP AF                
  5945  f5             PUSH AF               
  5946  dc8237         CALL C,3782           ; _TAN
  5949  f1             POP AF                
  594A  d8             RET C                 
  594B  ca7141         JP Z,4171             
  594E  181e           JR 596E               

L02_5950:      ; vient de 02:5942
  5950  feaf           CP AF                 
  5952  200c           JR NZ,5960            
  5954  f1             POP AF                
  5955  f5             PUSH AF               
  5956  dc8837         CALL C,3788           ; _ATAN
  5959  f1             POP AF                
  595A  d8             RET C                 
  595B  ca6a43         JP Z,436A             
  595E  180e           JR 596E               

L02_5960:      ; vient de 02:5952
  5960  feb0           CP B0                 
  5962  200d           JR NZ,5971            
  5964  f1             POP AF                
  5965  f5             PUSH AF               
  5966  dc8e37         CALL C,378E           ; _SINH
  5969  f1             POP AF                
  596A  d8             RET C                 
  596B  ca1941         JP Z,4119             
L02_596E:      ; 11 références
  596E  c34155         JP 5541               

L02_5971:      ; vient de 02:5962
  5971  feb1           CP B1                 
  5973  200c           JR NZ,5981            
  5975  f1             POP AF                
  5976  f5             PUSH AF               
  5977  dcc839         CALL C,39C8           ; _ASINH
  597A  f1             POP AF                
  597B  d8             RET C                 
  597C  cad041         JP Z,41D0             
  597F  18ed           JR 596E               

L02_5981:      ; vient de 02:5973
  5981  feb2           CP B2                 
  5983  200c           JR NZ,5991            
  5985  f1             POP AF                
  5986  f5             PUSH AF               
  5987  dc9437         CALL C,3794           ; _COSH
  598A  f1             POP AF                
  598B  d8             RET C                 
  598C  ca2041         JP Z,4120             
  598F  18dd           JR 596E               

L02_5991:      ; vient de 02:5983
  5991  feb3           CP B3                 
  5993  200c           JR NZ,59A1            
  5995  f1             POP AF                
  5996  f5             PUSH AF               
  5997  dc9a37         CALL C,379A           ; _ACOSH
  599A  f1             POP AF                
  599B  d8             RET C                 
  599C  cad741         JP Z,41D7             
  599F  18cd           JR 596E               

L02_59A1:      ; vient de 02:5993
  59A1  feb4           CP B4                 
  59A3  200c           JR NZ,59B1            
  59A5  f1             POP AF                
  59A6  f5             PUSH AF               
  59A7  dca037         CALL C,37A0           ; _TANH
  59AA  f1             POP AF                
  59AB  d8             RET C                 
  59AC  ca6a41         JP Z,416A             
  59AF  18bd           JR 596E               

L02_59B1:      ; vient de 02:59A3
  59B1  feb5           CP B5                 
  59B3  200c           JR NZ,59C1            
  59B5  f1             POP AF                
  59B6  f5             PUSH AF               
  59B7  dcec39         CALL C,39EC           ; _ATANH
  59BA  f1             POP AF                
  59BB  d8             RET C                 
  59BC  ca6343         JP Z,4363             
  59BF  18ad           JR 596E               

L02_59C1:      ; vient de 02:59B3
  59C1  fe49           CP 49                 
  59C3  2052           JR NZ,5A17            
  59C5  f1             POP AF                
  59C6  ca4040         JP Z,4040             
  59C9  3004           JR NC,59CF            
  59CB  cdf839         CALL 39F8             ; _FPRECIP
  59CE  c9             RET                   

L02_59CF:      ; utilisée seulement par du calcul de ! ; vient de 02:59C9, 02:7DC0
  59CF  fe06           CP 06                 
  59D1  2807           JR Z,59DA             
  59D3  cdfb16         CALL 16FB             
  59D6  fe07           CP 07                 
  59D8  2094           JR NZ,596E            
L02_59DA:      ; vient de 02:59D1
  59DA  af             XOR A                 
L02_59DB:      ; vient de 02:5FED
  59DB  f5             PUSH AF               
  59DC  cd865f         CALL 5F86             
  59DF  3ac0c0         LD A,(C0C0)           ; _OP6
  59E2  2600           LD H,00               
  59E4  6f             LD L,A                
  59E5  cd601f         CALL 1F60             
  59E8  eb             EX DE,HL              
  59E9  78             LD A,B                
  59EA  cdda36         CALL 36DA             
  59ED  cd4022         CALL 2240             
  59F0  f1             POP AF                
  59F1  cdc076         CALL 76C0             
L02_59F4:      ; vient de 02:5F21
  59F4  cddb21         CALL 21DB             
L02_59F7:      ; vient de 02:7E89
  59F7  d7             RST 10                
  59F8  cbfe           SET 7,(HL)            
L02_59FA:      ; 17 références
  59FA  cddb21         CALL 21DB             
L02_59FD:      ; 15 références
  59FD  cd2522         CALL 2225             ; _RAM_PAGE_7
  5A00  3a7dd2         LD A,(D27D)           
  5A03  fe01           CP 01                 
  5A05  d8             RET C                 
  5A06  2a7ed2         LD HL,(D27E)          
  5A09  cbfe           SET 7,(HL)            
  5A0B  2805           JR Z,5A12             
  5A0D  2a80d2         LD HL,(D280)          
  5A10  cbfe           SET 7,(HL)            
L02_5A12:      ; vient de 02:5A0B
  5A12  af             XOR A                 
  5A13  327dd2         LD (D27D),A           
  5A16  c9             RET                   

L02_5A17:      ; vient de 02:59C3
  5A17  feb7           CP B7                 
  5A19  2026           JR NZ,5A41            
  5A1B  cd4637         CALL 3746             
  5A1E  f1             POP AF                
  5A1F  cda064         CALL 64A0             
  5A22  cdfc51         CALL 51FC             
  5A25  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  5A28  fe24           CP 24                 
  5A2A  280d           JR Z,5A39             
  5A2C  cd3158         CALL 5831             
  5A2F  eb             EX DE,HL              
  5A30  cd3657         CALL 5736             
  5A33  cd7b7b         CALL 7B7B             
  5A36  cd9a5f         CALL 5F9A             
L02_5A39:      ; vient de 02:5A2A
  5A39  3e40           LD A,40               
  5A3B  cdc076         CALL 76C0             
  5A3E  c3fd59         JP 59FD               

L02_5A41:      ; vient de 02:5A19
  5A41  fea0           CP A0                 
  5A43  200a           JR NZ,5A4F            
  5A45  f1             POP AF                
  5A46  cad340         JP Z,40D3             
  5A49  3037           JR NC,5A82            
  5A4B  cda637         CALL 37A6             ; _SQROOTP
  5A4E  c9             RET                   

L02_5A4F:      ; vient de 02:5A43
  5A4F  fe4a           CP 4A                 
  5A51  2032           JR NZ,5A85            
  5A53  f1             POP AF                
  5A54  ca1240         JP Z,4012             
  5A57  3004           JR NC,5A5D            
  5A59  cd9839         CALL 3998             ; _FPSQUARE
  5A5C  c9             RET                   

L02_5A5D:      ; vient de 02:5A57
  5A5D  fe06           CP 06                 
  5A5F  201a           JR NZ,5A7B            
L02_5A61:      ; vient de 02:5A80
  5A61  cdfc51         CALL 51FC             
  5A64  cd2c58         CALL 582C             
  5A67  cd7b7b         CALL 7B7B             
  5A6A  cdf836         CALL 36F8             
  5A6D  cdda36         CALL 36DA             
  5A70  2ac0c0         LD HL,(C0C0)          ; _OP6
  5A73  cd354f         CALL 4F35             
  5A76  cde072         CALL 72E0             
  5A79  1829           JR 5AA4               

L02_5A7B:      ; vient de 02:5A5F
  5A7B  cdfb16         CALL 16FB             
  5A7E  fe07           CP 07                 
  5A80  28df           JR Z,5A61             
L02_5A82:      ; vient de 02:5A49, 02:5ABC
  5A82  c34155         JP 5541               

L02_5A85:      ; vient de 02:5A51
  5A85  fea1           CP A1                 
  5A87  2035           JR NZ,5ABE            
  5A89  f1             POP AF                
  5A8A  3004           JR NC,5A90            
  5A8C  cd8e3d         CALL 3D8E             
  5A8F  c9             RET                   

L02_5A90:      ; vient de 02:5A8A
  5A90  2004           JR NZ,5A96            
  5A92  cd8639         CALL 3986             
  5A95  c9             RET                   

L02_5A96:      ; vient de 02:5A90
  5A96  1605           LD D,05               
L02_5A98:      ; vient de 02:5AD2, 02:5AE4, 02:5AF6
  5A98  d5             PUSH DE               
  5A99  fe06           CP 06                 
  5A9B  200a           JR NZ,5AA7            
L02_5A9D:      ; vient de 02:5AB5
  5A9D  cd2458         CALL 5824             
L02_5AA0:      ; vient de 02:5AAE
  5AA0  f1             POP AF                
L02_5AA1:      ; vient de 02:5B0A
  5AA1  cde979         CALL 79E9             
L02_5AA4:      ; vient de 02:5A79
  5AA4  c3fa59         JP 59FA               

L02_5AA7:      ; vient de 02:5A9B
  5AA7  fe02           CP 02                 
  5AA9  2005           JR NZ,5AB0            
L02_5AAB:      ; vient de 02:5AB9
  5AAB  cd4158         CALL 5841             
  5AAE  18f0           JR 5AA0               

L02_5AB0:      ; vient de 02:5AA9
  5AB0  cdfb16         CALL 16FB             
  5AB3  fe07           CP 07                 
  5AB5  28e6           JR Z,5A9D             
  5AB7  fe03           CP 03                 
  5AB9  28f0           JR Z,5AAB             
  5ABB  d1             POP DE                
  5ABC  18c4           JR 5A82               

L02_5ABE:      ; vient de 02:5A87
  5ABE  fea3           CP A3                 
  5AC0  2012           JR NZ,5AD4            
  5AC2  f1             POP AF                
  5AC3  ca6145         JP Z,4561             
  5AC6  3008           JR NC,5AD0            
  5AC8  cf             RST 08                
  5AC9  cd043a         CALL 3A04             ; _FRAC
  5ACC  cd5c17         CALL 175C             
  5ACF  c9             RET                   

L02_5AD0:      ; vient de 02:5AC6
  5AD0  1606           LD D,06               
  5AD2  18c4           JR 5A98               

L02_5AD4:      ; vient de 02:5AC0
  5AD4  fea4           CP A4                 
  5AD6  200e           JR NZ,5AE6            
  5AD8  f1             POP AF                
  5AD9  ca7b45         JP Z,457B             
  5ADC  3004           JR NC,5AE2            
  5ADE  cd043a         CALL 3A04             ; _FRAC
  5AE1  c9             RET                   

L02_5AE2:      ; vient de 02:5ADC
  5AE2  1607           LD D,07               
  5AE4  18b2           JR 5A98               

L02_5AE6:      ; vient de 02:5AD6
  5AE6  fea5           CP A5                 
  5AE8  200e           JR NZ,5AF8            
  5AEA  f1             POP AF                
  5AEB  ca8945         JP Z,4589             
  5AEE  3004           JR NC,5AF4            
  5AF0  cd0a3a         CALL 3A0A             ; _INTGR
  5AF3  c9             RET                   

L02_5AF4:      ; vient de 02:5AEE
  5AF4  1608           LD D,08               
  5AF6  18a0           JR 5A98               

L02_5AF8:      ; vient de 02:5AE8
  5AF8  fec8           CP C8                 
  5AFA  2041           JR NZ,5B3D            
  5AFC  f1             POP AF                
  5AFD  ca3645         JP Z,4536             
  5B00  d8             RET C                 
  5B01  fe07           CP 07                 
  5B03  2007           JR NZ,5B0C            
  5B05  cd2158         CALL 5821             
L02_5B08:      ; vient de 02:5B13
  5B08  3e04           LD A,04               
  5B0A  1895           JR 5AA1               

L02_5B0C:      ; vient de 02:5B03
  5B0C  fe03           CP 03                 
  5B0E  2005           JR NZ,5B15            
  5B10  cd3e58         CALL 583E             
  5B13  18f3           JR 5B08               

L02_5B15:      ; vient de 02:5B0E, 02:5C88
  5B15  fe06           CP 06                 
  5B17  2005           JR NZ,5B1E            
  5B19  cd2458         CALL 5824             
  5B1C  1811           JR 5B2F               

L02_5B1E:      ; vient de 02:5B17
  5B1E  fe02           CP 02                 
  5B20  2005           JR NZ,5B27            
  5B22  cd4158         CALL 5841             
  5B25  1808           JR 5B2F               

L02_5B27:      ; vient de 02:5B20
  5B27  fe04           CP 04                 
  5B29  c24855         JP NZ,5548            
  5B2C  cd5f58         CALL 585F             
L02_5B2F:      ; vient de 02:5B1C, 02:5B25
  5B2F  3aaac0         LD A,(C0AA)           ; _OP4
  5B32  e61e           AND 1E                
  5B34  47             LD B,A                
  5B35  cdd436         CALL 36D4             
  5B38  cd807b         CALL 7B80             
  5B3B  187b           JR 5BB8               

L02_5B3D:      ; vient de 02:5AFA
  5B3D  fe46           CP 46                 
  5B3F  200e           JR NZ,5B4F            
  5B41  f1             POP AF                
  5B42  3004           JR NC,5B48            
  5B44  cdac37         CALL 37AC             
  5B47  c9             RET                   

L02_5B48:      ; vient de 02:5B42, 02:5B80, 02:6076, 02:6087
  5B48  fe04           CP 04                 
  5B4A  ca5055         JP Z,5550             
  5B4D  184b           JR 5B9A               

L02_5B4F:      ; vient de 02:5B3F
  5B4F  fea2           CP A2                 
  5B51  2028           JR NZ,5B7B            
  5B53  f1             POP AF                
  5B54  daea15         JP C,15EA             
  5B57  ca9840         JP Z,4098             
  5B5A  fe05           CP 05                 
  5B5C  ca0057         JP Z,5700             
  5B5F  21e079         LD HL,79E0            
L02_5B62:      ; vient de 02:5CFF, 02:5D19, 02:5D21
  5B62  e5             PUSH HL               
  5B63  fe06           CP 06                 
  5B65  cabc5c         JP Z,5CBC             
  5B68  fe07           CP 07                 
  5B6A  cabc5c         JP Z,5CBC             
  5B6D  fe03           CP 03                 
  5B6F  cac65c         JP Z,5CC6             
  5B72  fe02           CP 02                 
  5B74  cac65c         JP Z,5CC6             
  5B77  e1             POP HL                
  5B78  c34155         JP 5541               

L02_5B7B:      ; vient de 02:5B51
  5B7B  feb6           CP B6                 
  5B7D  2013           JR NZ,5B92            
  5B7F  f1             POP AF                
  5B80  30c6           JR NC,5B48            
  5B82  cd6014         CALL 1460             
  5B85  c8             RET Z                 
  5B86  3a89c0         LD A,(C089)           ; _OP1
  5B89  f5             PUSH AF               
  5B8A  cdc711         CALL 11C7             ; _op1set1
  5B8D  f1             POP AF                
  5B8E  3289c0         LD (C089),A           ; _OP1
  5B91  c9             RET                   

L02_5B92:      ; vient de 02:5B7D
  5B92  fe45           CP 45                 
  5B94  2007           JR NZ,5B9D            
  5B96  f1             POP AF                
  5B97  daf115         JP C,15F1             
L02_5B9A:      ; vient de 02:5B4D, 02:5BA2, 02:5BFA
  5B9A  c3b00e         JP 0EB0               

L02_5B9D:      ; vient de 02:5B94
  5B9D  feb8           CP B8                 
  5B9F  2019           JR NZ,5BBA            
  5BA1  f1             POP AF                
  5BA2  30f6           JR NC,5B9A            
  5BA4  cd7d64         CALL 647D             
  5BA7  67             LD H,A                
  5BA8  6f             LD L,A                
  5BA9  22c8c0         LD (C0C8),HL          ; _OP6+8
  5BAC  cd451f         CALL 1F45             
  5BAF  cdc063         CALL 63C0             
  5BB2  cd4022         CALL 2240             
  5BB5  cde873         CALL 73E8             
L02_5BB8:      ; vient de 02:5B3B
  5BB8  1817           JR 5BD1               

L02_5BBA:      ; vient de 02:5B9F
  5BBA  fe4b           CP 4B                 
  5BBC  2016           JR NZ,5BD4            
  5BBE  f1             POP AF                
  5BBF  cda064         CALL 64A0             
  5BC2  cd0858         CALL 5808             
  5BC5  7c             LD A,H                
  5BC6  65             LD H,L                
  5BC7  6f             LD L,A                
  5BC8  22c8c0         LD (C0C8),HL          ; _OP6+8
  5BCB  cd2c58         CALL 582C             
  5BCE  cd9774         CALL 7497             
L02_5BD1:      ; vient de 02:5BB8, 02:5C1F
  5BD1  c3fa59         JP 59FA               

L02_5BD4:      ; vient de 02:5BBC
  5BD4  fec1           CP C1                 
  5BD6  2005           JR NZ,5BDD            
  5BD8  21b837         LD HL,37B8            
  5BDB  1810           JR 5BED               

L02_5BDD:      ; vient de 02:5BD6
  5BDD  fec2           CP C2                 
  5BDF  2005           JR NZ,5BE6            
  5BE1  21586b         LD HL,6B58            
  5BE4  1807           JR 5BED               

L02_5BE6:      ; vient de 02:5BDF
  5BE6  fe14           CP 14                 
  5BE8  2012           JR NZ,5BFC            
  5BEA  21be37         LD HL,37BE            
L02_5BED:      ; vient de 02:5BDB, 02:5BE4, 02:5C03
  5BED  cd705f         CALL 5F70             
  5BF0  f1             POP AF                
  5BF1  e5             PUSH HL               
  5BF2  fe04           CP 04                 
  5BF4  2850           JR Z,5C46             
  5BF6  fe05           CP 05                 
  5BF8  284c           JR Z,5C46             
  5BFA  189e           JR 5B9A               

L02_5BFC:      ; vient de 02:5BE8
  5BFC  fe13           CP 13                 
  5BFE  2005           JR NZ,5C05            
  5C00  21c437         LD HL,37C4            
  5C03  18e8           JR 5BED               

L02_5C05:      ; vient de 02:5BFE
  5C05  fec3           CP C3                 
  5C07  2018           JR NZ,5C21            
  5C09  f1             POP AF                
  5C0A  fe04           CP 04                 
  5C0C  2808           JR Z,5C16             
  5C0E  cdfb16         CALL 16FB             
  5C11  fe05           CP 05                 
  5C13  c28b5c         JP NZ,5C8B            
L02_5C16:      ; vient de 02:5C0C
  5C16  cd5f58         CALL 585F             
  5C19  cdc769         CALL 69C7             
L02_5C1C:      ; vient de 02:5C37
  5C1C  cd705f         CALL 5F70             
  5C1F  18b0           JR 5BD1               

L02_5C21:      ; vient de 02:5C07
  5C21  fec4           CP C4                 
  5C23  2014           JR NZ,5C39            
  5C25  f1             POP AF                
  5C26  fe04           CP 04                 
  5C28  2807           JR Z,5C31             
  5C2A  cdfb16         CALL 16FB             
  5C2D  fe05           CP 05                 
  5C2F  205a           JR NZ,5C8B            
L02_5C31:      ; vient de 02:5C28
  5C31  cd5f58         CALL 585F             
  5C34  cdc369         CALL 69C3             
  5C37  18e3           JR 5C1C               

L02_5C39:      ; vient de 02:5C23
  5C39  febc           CP BC                 
  5C3B  2025           JR NZ,5C62            
  5C3D  217d73         LD HL,737D            
L02_5C40:      ; vient de 02:5C69
  5C40  f1             POP AF                
  5C41  e5             PUSH HL               
  5C42  fe06           CP 06                 
  5C44  200b           JR NZ,5C51            
L02_5C46:      ; vient de 02:5BF4, 02:5BF8, 02:5C53, 02:5C5A, 02:5C5E
  5C46  cd0858         CALL 5808             
  5C49  e1             POP HL                
  5C4A  cd505c         CALL 5C50             
  5C4D  c3fd59         JP 59FD               

L02_5C50:      ; vient de 02:5C4A, 02:5CC0, 02:5FE1, 02:5FF6
  5C50  e9             JP (HL)               

L02_5C51:      ; vient de 02:5C44
  5C51  fe02           CP 02                 
  5C53  28f1           JR Z,5C46             
  5C55  cdfb16         CALL 16FB             
  5C58  fe07           CP 07                 
  5C5A  28ea           JR Z,5C46             
  5C5C  fe03           CP 03                 
  5C5E  28e6           JR Z,5C46             
  5C60  1829           JR 5C8B               

L02_5C62:      ; vient de 02:5C3B
  5C62  febb           CP BB                 
  5C64  2005           JR NZ,5C6B            
  5C66  218973         LD HL,7389            
  5C69  18d5           JR 5C40               

L02_5C6B:      ; vient de 02:5C64
  5C6B  fec9           CP C9                 
  5C6D  201f           JR NZ,5C8E            
  5C6F  f1             POP AF                
  5C70  cae30f         JP Z,0FE3             
  5C73  d8             RET C                 
  5C74  21e879         LD HL,79E8            
L02_5C77:      ; vient de 02:5D35
  5C77  fe05           CP 05                 
  5C79  ca0057         JP Z,5700             
  5C7C  e5             PUSH HL               
  5C7D  fe07           CP 07                 
  5C7F  cabc5c         JP Z,5CBC             
  5C82  fe03           CP 03                 
  5C84  cac65c         JP Z,5CC6             
  5C87  e1             POP HL                
  5C88  c3155b         JP 5B15               

L02_5C8B:      ; vient de 02:5C13, 02:5C2F, 02:5C60
  5C8B  c3b00e         JP 0EB0               

L02_5C8E:      ; vient de 02:5C6D
  5C8E  feba           CP BA                 
  5C90  2039           JR NZ,5CCB            
  5C92  f1             POP AF                
  5C93  ca9840         JP Z,4098             
  5C96  daea15         JP C,15EA             
  5C99  fe06           CP 06                 
  5C9B  2009           JR NZ,5CA6            
L02_5C9D:      ; vient de 02:5CA8, 02:5CAC, 02:5CB0
  5C9D  cd0858         CALL 5808             
  5CA0  cd8d73         CALL 738D             
  5CA3  c3fd59         JP 59FD               

L02_5CA6:      ; vient de 02:5C9B
  5CA6  fe07           CP 07                 
  5CA8  28f3           JR Z,5C9D             
  5CAA  fe02           CP 02                 
  5CAC  28ef           JR Z,5C9D             
  5CAE  fe03           CP 03                 
  5CB0  28eb           JR Z,5C9D             
  5CB2  06a2           LD B,A2               
  5CB4  fe05           CP 05                 
  5CB6  ca0057         JP Z,5700             
  5CB9  c34155         JP 5541               

L02_5CBC:      ; vient de 02:5B65, 02:5B6A, 02:5C7F
  5CBC  cd2458         CALL 5824             
L02_5CBF:      ; vient de 02:5CC9
  5CBF  e1             POP HL                
  5CC0  cd505c         CALL 5C50             
L02_5CC3:      ; vient de 02:5D31, 02:5D41, 02:5D53
  5CC3  c3fa59         JP 59FA               

L02_5CC6:      ; vient de 02:5B6F, 02:5B74, 02:5C84
  5CC6  cd4158         CALL 5841             
  5CC9  18f4           JR 5CBF               

L02_5CCB:      ; vient de 02:5C90
  5CCB  feca           CP CA                 
  5CCD  2015           JR NZ,5CE4            
  5CCF  f1             POP AF                
  5CD0  cae00f         JP Z,0FE0             
  5CD3  da2112         JP C,1221             ; _OP1SET0
  5CD6  fe05           CP 05                 
  5CD8  ca0057         JP Z,5700             
  5CDB  fe02           CP 02                 
  5CDD  2830           JR Z,5D0F             
  5CDF  21e479         LD HL,79E4            
  5CE2  1840           JR 5D24               

L02_5CE4:      ; vient de 02:5CCD
  5CE4  fecb           CP CB                 
  5CE6  205c           JR NZ,5D44            
  5CE8  f1             POP AF                
  5CE9  300b           JR NC,5CF6            
L02_5CEB:      ; vient de 02:7A10
  5CEB  cddf15         CALL 15DF             
  5CEE  ca2112         JP Z,1221             ; _OP1SET0
  5CF1  3e04           LD A,04               
  5CF3  c3f814         JP 14F8               

L02_5CF6:      ; vient de 02:5CE9
  5CF6  2814           JR Z,5D0C             
  5CF8  fe05           CP 05                 
  5CFA  ca0057         JP Z,5700             
  5CFD  fe04           CP 04                 
  5CFF  ca625b         JP Z,5B62             
  5D02  fe02           CP 02                 
  5D04  2016           JR NZ,5D1C            
  5D06  d7             RST 10                
  5D07  cd8c64         CALL 648C             
  5D0A  2008           JR NZ,5D14            
L02_5D0C:      ; vient de 02:5CF6
  5D0C  c3d70f         JP 0FD7               

L02_5D0F:      ; vient de 02:5CDD
  5D0F  cd4158         CALL 5841             
  5D12  1817           JR 5D2B               

L02_5D14:      ; vient de 02:5D0A
  5D14  21dc79         LD HL,79DC            
  5D17  3e02           LD A,02               
  5D19  c3625b         JP 5B62               

L02_5D1C:      ; vient de 02:5D04
  5D1C  21dc79         LD HL,79DC            
  5D1F  fe06           CP 06                 
  5D21  ca625b         JP Z,5B62             
L02_5D24:      ; vient de 02:5CE2
  5D24  fe06           CP 06                 
  5D26  200b           JR NZ,5D33            
  5D28  cd2458         CALL 5824             
L02_5D2B:      ; vient de 02:5D12
  5D2B  cd2112         CALL 1221             ; _OP1SET0
  5D2E  cd0b7b         CALL 7B0B             
  5D31  1890           JR 5CC3               

L02_5D33:      ; vient de 02:5D26
  5D33  fe04           CP 04                 
  5D35  c2775c         JP NZ,5C77            
  5D38  cd5f58         CALL 585F             
  5D3B  cd2112         CALL 1221             ; _OP1SET0
  5D3E  cd756b         CALL 6B75             
  5D41  c3c35c         JP 5CC3               

L02_5D44:      ; vient de 02:5CE6
  5D44  feb9           CP B9                 
  5D46  2017           JR NZ,5D5F            
  5D48  f1             POP AF                
  5D49  fe02           CP 02                 
  5D4B  2009           JR NZ,5D56            
  5D4D  cd4158         CALL 5841             
L02_5D50:      ; vient de 02:5D5D
  5D50  cd8779         CALL 7987             
  5D53  c3c35c         JP 5CC3               

L02_5D56:      ; vient de 02:5D4B
  5D56  fe03           CP 03                 
  5D58  2051           JR NZ,5DAB            
  5D5A  cd3e58         CALL 583E             
  5D5D  18f1           JR 5D50               

L02_5D5F:      ; vient de 02:5D46
  5D5F  fec6           CP C6                 
  5D61  201f           JR NZ,5D82            
  5D63  f1             POP AF                
  5D64  fe02           CP 02                 
  5D66  2011           JR NZ,5D79            
L02_5D68:      ; vient de 02:5D80
  5D68  cd0858         CALL 5808             
  5D6B  6c             LD L,H                
  5D6C  2600           LD H,00               
  5D6E  cd7258         CALL 5872             
  5D71  cd7e7b         CALL 7B7E             
  5D74  cddf10         CALL 10DF             ; _OP4TOOP1
  5D77  1828           JR 5DA1               

L02_5D79:      ; vient de 02:5D66
  5D79  fe03           CP 03                 
  5D7B  202e           JR NZ,5DAB            
  5D7D  cdfb16         CALL 16FB             
  5D80  18e6           JR 5D68               

L02_5D82:      ; vient de 02:5D61
  5D82  fec5           CP C5                 
  5D84  2028           JR NZ,5DAE            
  5D86  cd705f         CALL 5F70             
  5D89  f1             POP AF                
  5D8A  fe04           CP 04                 
  5D8C  2016           JR NZ,5DA4            
L02_5D8E:      ; vient de 02:5DA9
  5D8E  cd0858         CALL 5808             
  5D91  7c             LD A,H                
  5D92  b7             OR A                  
  5D93  c2bc0e         JP NZ,0EBC            
  5D96  cd5058         CALL 5850             
  5D99  0604           LD B,04               
  5D9B  cd807b         CALL 7B80             
  5D9E  cddf10         CALL 10DF             ; _OP4TOOP1
L02_5DA1:      ; vient de 02:5D77, 02:5DFC
  5DA1  c3fd59         JP 59FD               

L02_5DA4:      ; vient de 02:5D8C
  5DA4  cdfb16         CALL 16FB             
  5DA7  fe05           CP 05                 
  5DA9  28e3           JR Z,5D8E             
L02_5DAB:      ; 9 références
  5DAB  c3b00e         JP 0EB0               

L02_5DAE:      ; vient de 02:5D84
  5DAE  fe0a           CP 0A                 
  5DB0  2006           JR NZ,5DB8            
  5DB2  f1             POP AF                
  5DB3  da066d         JP C,6D06             
  5DB6  18f3           JR 5DAB               

L02_5DB8:      ; vient de 02:5DB0
  5DB8  fecd           CP CD                 
  5DBA  2007           JR NZ,5DC3            
  5DBC  f1             POP AF                
  5DBD  30ec           JR NC,5DAB            
  5DBF  cdd037         CALL 37D0             
  5DC2  c9             RET                   

L02_5DC3:      ; vient de 02:5DBA
  5DC3  fece           CP CE                 
  5DC5  2007           JR NZ,5DCE            
  5DC7  f1             POP AF                
  5DC8  30e1           JR NC,5DAB            
  5DCA  cdd637         CALL 37D6             
  5DCD  c9             RET                   

L02_5DCE:      ; vient de 02:5DC5
  5DCE  fecf           CP CF                 
  5DD0  2007           JR NZ,5DD9            
  5DD2  f1             POP AF                
  5DD3  30d6           JR NC,5DAB            
  5DD5  cddc37         CALL 37DC             
  5DD8  c9             RET                   

L02_5DD9:      ; vient de 02:5DD0
  5DD9  fed0           CP D0                 
  5DDB  2007           JR NZ,5DE4            
  5DDD  f1             POP AF                
  5DDE  30cb           JR NC,5DAB            
  5DE0  cde237         CALL 37E2             
  5DE3  c9             RET                   

L02_5DE4:      ; vient de 02:5DDB
  5DE4  fec7           CP C7                 
  5DE6  2016           JR NZ,5DFE            
  5DE8  f1             POP AF                
  5DE9  fe0c           CP 0C                 
  5DEB  20be           JR NZ,5DAB            
L02_5DED:      ; vient de 02:600B
  5DED  cd1257         CALL 5712             
  5DF0  eb             EX DE,HL              
  5DF1  78             LD A,B                
  5DF2  cd943d         CALL 3D94             
  5DF5  eb             EX DE,HL              
  5DF6  cdd417         CALL 17D4             
  5DF9  cd1e11         CALL 111E             ; _OP2TOOP1
  5DFC  18a3           JR 5DA1               

L02_5DFE:      ; vient de 02:5DE6
  5DFE  fe01           CP 01                 
  5E00  200f           JR NZ,5E11            
  5E02  f1             POP AF                
  5E03  c8             RET Z                 
  5E04  fe02           CP 02                 
  5E06  20a3           JR NZ,5DAB            
  5E08  cd0858         CALL 5808             
  5E0B  7c             LD A,H                
  5E0C  cd4a5e         CALL 5E4A             
  5E0F  182b           JR 5E3C               

L02_5E11:      ; vient de 02:5E00
  5E11  fe02           CP 02                 
  5E13  201c           JR NZ,5E31            
  5E15  f1             POP AF                
  5E16  f5             PUSH AF               
  5E17  cce837         CALL Z,37E8           
  5E1A  f1             POP AF                
  5E1B  c8             RET Z                 
  5E1C  fe02           CP 02                 
  5E1E  204b           JR NZ,5E6B            
  5E20  cd0858         CALL 5808             
  5E23  7c             LD A,H                
  5E24  fe02           CP 02                 
  5E26  c2bc0e         JP NZ,0EBC            
  5E29  cd545e         CALL 5E54             
  5E2C  cd6c7a         CALL 7A6C             
  5E2F  180b           JR 5E3C               

L02_5E31:      ; vient de 02:5E13
  5E31  fe03           CP 03                 
  5E33  2029           JR NZ,5E5E            
  5E35  f1             POP AF                
  5E36  cd3f5e         CALL 5E3F             
  5E39  cd597a         CALL 7A59             
L02_5E3C:      ; vient de 02:5E0F, 02:5E2F, 02:5E69
  5E3C  c3fa59         JP 59FA               

L02_5E3F:      ; vient de 02:5E36, 02:5E63
  5E3F  fe02           CP 02                 
  5E41  2028           JR NZ,5E6B            
  5E43  cd0858         CALL 5808             
  5E46  7c             LD A,H                
  5E47  213100         LD HL,0031            
L02_5E4A:      ; utilisée seulement par du calcul de ►Rec ; vient de 02:5E0C
  5E4A  fe01           CP 01                 
  5E4C  cabc0e         JP Z,0EBC             
  5E4F  fe04           CP 04                 
  5E51  d2bc0e         JP NC,0EBC            
L02_5E54:      ; vient de 02:5E29
  5E54  22c8c0         LD (C0C8),HL          ; _OP6+8
  5E57  6c             LD L,H                
  5E58  cdd51e         CALL 1ED5             
  5E5B  c35b58         JP 585B               

L02_5E5E:      ; vient de 02:5E33
  5E5E  fe04           CP 04                 
  5E60  200c           JR NZ,5E6E            
  5E62  f1             POP AF                
  5E63  cd3f5e         CALL 5E3F             
  5E66  cd727a         CALL 7A72             
  5E69  18d1           JR 5E3C               

L02_5E6B:      ; vient de 02:5E1E, 02:5E41, 02:5E75, 02:5E8C
  5E6B  c3b00e         JP 0EB0               

L02_5E6E:      ; vient de 02:5E60
  5E6E  1603           LD D,03               
  5E70  fe06           CP 06                 
  5E72  2008           JR NZ,5E7C            
L02_5E74:      ; vient de 02:5E7F, 02:5E84
  5E74  f1             POP AF                
  5E75  30f4           JR NC,5E6B            
  5E77  7a             LD A,D                
  5E78  cdee37         CALL 37EE             
  5E7B  c9             RET                   

L02_5E7C:      ; vient de 02:5E72
  5E7C  15             DEC D                 
  5E7D  fe08           CP 08                 
  5E7F  28f3           JR Z,5E74             
  5E81  15             DEC D                 
  5E82  fe07           CP 07                 
  5E84  28ee           JR Z,5E74             
  5E86  fe09           CP 09                 
  5E88  2004           JR NZ,5E8E            
  5E8A  f1             POP AF                
  5E8B  d8             RET C                 
  5E8C  18dd           JR 5E6B               

L02_5E8E:      ; vient de 02:5E88
  5E8E  fed2           CP D2                 
  5E90  c2245f         JP NZ,5F24            
  5E93  f1             POP AF                
L02_5E94:      ; eigVc et e^, sin, cos d'une matrice réelle : valeurs propres par 05:4F3Ch ; vient de 02:590D
  5E94  cd2d17         CALL 172D             
  5E97  fdcb008e       RES 1,(IY+0)          ; trigflags
L02_5E9B:      ; vient de 02:5F30
  5E9B  cd4637         CALL 3746             
  5E9E  cda064         CALL 64A0             
  5EA1  c5             PUSH BC               
  5EA2  cd0858         CALL 5808             
  5EA5  cd6c16         CALL 166C             
  5EA8  281d           JR Z,5EC7             
  5EAA  2ac0c0         LD HL,(C0C0)          ; _OP6
  5EAD  cdf616         CALL 16F6             
  5EB0  f5             PUSH AF               
  5EB1  cc451f         CALL Z,1F45           
  5EB4  f1             POP AF                
  5EB5  c4521f         CALL NZ,1F52          
  5EB8  cd3657         CALL 5736             
  5EBB  c5             PUSH BC               
  5EBC  d5             PUSH DE               
  5EBD  78             LD A,B                
  5EBE  eb             EX DE,HL              
  5EBF  cd7e7b         CALL 7B7E             
  5EC2  e1             POP HL                
  5EC3  f1             POP AF                
  5EC4  cdfe36         CALL 36FE             
L02_5EC7:      ; vient de 02:5EA8
  5EC7  2ac0c0         LD HL,(C0C0)          ; _OP6
  5ECA  cdff51         CALL 51FF             
  5ECD  fdcb004e       BIT 1,(IY+0)          ; trigflags
  5ED1  2003           JR NZ,5ED6            
  5ED3  cd2c58         CALL 582C             
L02_5ED6:      ; vient de 02:5ED1
  5ED6  3ac0c0         LD A,(C0C0)           ; _OP6
  5ED9  2600           LD H,00               
  5EDB  6f             LD L,A                
  5EDC  e5             PUSH HL               
  5EDD  cd3a1f         CALL 1F3A             
  5EE0  eb             EX DE,HL              
  5EE1  78             LD A,B                
  5EE2  cdda36         CALL 36DA             
  5EE5  cd4022         CALL 2240             
  5EE8  e1             POP HL                
  5EE9  cdf616         CALL 16F6             
  5EEC  2805           JR Z,5EF3             
  5EEE  cd3a1f         CALL 1F3A             
  5EF1  1803           JR 5EF6               

L02_5EF3:      ; vient de 02:5EEC
  5EF3  cd601f         CALL 1F60             
L02_5EF6:      ; vient de 02:5EF1
  5EF6  ed53e5c0       LD (C0E5),DE          
  5EFA  78             LD A,B                
  5EFB  32e4c0         LD (C0E4),A           
  5EFE  cd3657         CALL 5736             
  5F01  cdf437         CALL 37F4             
  5F04  f1             POP AF                
  5F05  fdcb004e       BIT 1,(IY+0)          ; trigflags
  5F09  2811           JR Z,5F1C             
  5F0B  cb40           BIT 0,B               
  5F0D  2003           JR NZ,5F12            
  5F0F  cdf616         CALL 16F6             
L02_5F12:      ; vient de 02:5F0D
  5F12  c2fa59         JP NZ,59FA            
  5F15  cdfa59         CALL 59FA             
  5F18  cdfa37         CALL 37FA             
  5F1B  c9             RET                   

L02_5F1C:      ; vient de 02:5F09
  5F1C  fed2           CP D2                 
  5F1E  c2477d         JP NZ,7D47            
  5F21  c3f459         JP 59F4               

L02_5F24:      ; vient de 02:5E90
  5F24  fed1           CP D1                 
  5F26  200b           JR NZ,5F33            
  5F28  f1             POP AF                
  5F29  cd2d17         CALL 172D             
  5F2C  fdcb00ce       SET 1,(IY+0)          ; trigflags
  5F30  c39b5e         JP 5E9B               

L02_5F33:      ; vient de 02:5F26
  5F33  fe12           CP 12                 
  5F35  201a           JR NZ,5F51            
  5F37  f1             POP AF                
  5F38  f5             PUSH AF               
  5F39  dc0038         CALL C,3800           ; _RNDGUARD
  5F3C  f1             POP AF                
  5F3D  d8             RET C                 
  5F3E  2004           JR NZ,5F44            
  5F40  cd0638         CALL 3806             
  5F43  c9             RET                   

L02_5F44:      ; vient de 02:5F3E
  5F44  cd5012         CALL 1250             
  5F47  110080         LD DE,8000            
  5F4A  d5             PUSH DE               
  5F4B  c38d51         JP 518D               

L02_5F4E:      ; vient de 02:5F81
  5F4E  c3b00e         JP 0EB0               

L02_5F51:      ; vient de 02:5F35
  5F51  fed4           CP D4                 
  5F53  204c           JR NZ,5FA1            
  5F55  cd4637         CALL 3746             
  5F58  f1             POP AF                
  5F59  fe04           CP 04                 
  5F5B  201d           JR NZ,5F7A            
L02_5F5D:      ; vient de 02:5F7F
  5F5D  cd0858         CALL 5808             
  5F60  110100         LD DE,0001            
  5F63  b7             OR A                  
  5F64  ed52           SBC HL,DE             
  5F66  cabc0e         JP Z,0EBC             
  5F69  19             ADD HL,DE             
  5F6A  cd0c38         CALL 380C             
  5F6D  cdfd59         CALL 59FD             
L02_5F70:      ; 8 références
  5F70  ed5b25ce       LD DE,(CE25)          
  5F74  1b             DEC DE                
  5F75  ed5325ce       LD (CE25),DE          
  5F79  c9             RET                   

L02_5F7A:      ; vient de 02:5F5B
  5F7A  cdfb16         CALL 16FB             
  5F7D  fe05           CP 05                 
  5F7F  28dc           JR Z,5F5D             
  5F81  18cb           JR 5F4E               

L02_5F83:      ; vient de 02:6348
  5F83  cda064         CALL 64A0             
L02_5F86:      ; vient de 02:59DC
  5F86  cdd957         CALL 57D9             
  5F89  f5             PUSH AF               
  5F8A  cdff51         CALL 51FF             
  5F8D  f1             POP AF                
L02_5F8E:      ; vient de 02:5FBC
  5F8E  22c8c0         LD (C0C8),HL          ; _OP6+8
  5F91  ca4022         JP Z,2240             
  5F94  cd2c58         CALL 582C             
  5F97  cd7b7b         CALL 7B7B             
L02_5F9A:      ; vient de 02:56DA, 02:586D, 02:5A36
  5F9A  cdd436         CALL 36D4             
  5F9D  cdfe36         CALL 36FE             
  5FA0  c9             RET                   

L02_5FA1:      ; vient de 02:5F53
  5FA1  febd           CP BD                 
  5FA3  2021           JR NZ,5FC6            
  5FA5  f1             POP AF                
  5FA6  47             LD B,A                
  5FA7  37             SCF                   
L02_5FA8:      ; vient de 02:5FCD
  5FA8  f5             PUSH AF               
  5FA9  cd4637         CALL 3746             
  5FAC  78             LD A,B                
  5FAD  cda064         CALL 64A0             
  5FB0  cdd957         CALL 57D9             
  5FB3  f5             PUSH AF               
  5FB4  7c             LD A,H                
  5FB5  bd             CP L                  
  5FB6  2803           JR Z,5FBB             
  5FB8  d2bc0e         JP NC,0EBC            
L02_5FBB:      ; vient de 02:5FB6
  5FBB  f1             POP AF                
  5FBC  cd8e5f         CALL 5F8E             
  5FBF  f1             POP AF                
  5FC0  cd237c         CALL 7C23             
  5FC3  c3fa59         JP 59FA               

L02_5FC6:      ; vient de 02:5FA3
  5FC6  febe           CP BE                 
  5FC8  2005           JR NZ,5FCF            
  5FCA  f1             POP AF                
  5FCB  47             LD B,A                
  5FCC  af             XOR A                 
  5FCD  18d9           JR 5FA8               

L02_5FCF:      ; vient de 02:5FC8
  5FCF  fed3           CP D3                 
  5FD1  202c           JR NZ,5FFF            
  5FD3  f1             POP AF                
  5FD4  cda064         CALL 64A0             
  5FD7  df             RST 18                
  5FD8  cd0558         CALL 5805             
  5FDB  cdff51         CALL 51FF             
  5FDE  217d73         LD HL,737D            
  5FE1  cd505c         CALL 5C50             
  5FE4  cf             RST 08                
  5FE5  cddb21         CALL 21DB             
  5FE8  cd4a22         CALL 224A             
  5FEB  3e80           LD A,80               
  5FED  cddb59         CALL 59DB             
  5FF0  cd0858         CALL 5808             
  5FF3  217d73         LD HL,737D            
  5FF6  cd505c         CALL 5C50             
  5FF9  cdd621         CALL 21D6             
  5FFC  ef             RST 28                
  5FFD  185d           JR 605C               

L02_5FFF:      ; vient de 02:5FD1
  5FFF  fec0           CP C0                 
  6001  200e           JR NZ,6011            
  6003  cd705f         CALL 5F70             
  6006  f1             POP AF                
  6007  e61e           AND 1E                
  6009  fe04           CP 04                 
  600B  caed5d         JP Z,5DED             
L02_600E:      ; vient de 02:6054
  600E  c3b00e         JP 0EB0               

L02_6011:      ; vient de 02:6001
  6011  fed5           CP D5                 
  6013  2005           JR NZ,601A            
  6015  f1             POP AF                
  6016  cd1238         CALL 3812             
  6019  c9             RET                   

L02_601A:      ; vient de 02:6013
  601A  fed6           CP D6                 
  601C  2005           JR NZ,6023            
  601E  f1             POP AF                
  601F  cd1838         CALL 3818             
  6022  c9             RET                   

L02_6023:      ; vient de 02:601C
  6023  febf           CP BF                 
  6025  2041           JR NZ,6068            
  6027  f1             POP AF                
  6028  e61e           AND 1E                
  602A  fe06           CP 06                 
  602C  2024           JR NZ,6052            
  602E  cd0858         CALL 5808             
  6031  e5             PUSH HL               
  6032  210200         LD HL,0002            
  6035  cd7258         CALL 5872             
  6038  e1             POP HL                
  6039  e5             PUSH HL               
  603A  cd6060         CALL 6060             
  603D  210200         LD HL,0002            
  6040  cda269         CALL 69A2             
  6043  e1             POP HL                
  6044  cd5f60         CALL 605F             
  6047  210100         LD HL,0001            
  604A  cda269         CALL 69A2             
  604D  cddf10         CALL 10DF             ; _OP4TOOP1
  6050  180a           JR 605C               

L02_6052:      ; vient de 02:602C
  6052  fe02           CP 02                 
  6054  20b8           JR NZ,600E            
  6056  cd0858         CALL 5808             
  6059  cd5f60         CALL 605F             
L02_605C:      ; vient de 02:5FFD, 02:6050
  605C  c3fd59         JP 59FD               

L02_605F:      ; vient de 02:6044, 02:6059
  605F  6c             LD L,H                
L02_6060:      ; vient de 02:603A
  6060  2600           LD H,00               
  6062  cdd417         CALL 17D4             
  6065  c31e11         JP 111E               ; _OP2TOOP1

L02_6068:      ; vient de 02:6025
  6068  fed7           CP D7                 
  606A  2005           JR NZ,6071            
  606C  f1             POP AF                
  606D  cd2438         CALL 3824             
  6070  c9             RET                   

L02_6071:      ; vient de 02:606A
  6071  fe47           CP 47                 
  6073  200d           JR NZ,6082            
  6075  f1             POP AF                
  6076  d2485b         JP NC,5B48            
  6079  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  607D  c8             RET Z                 
  607E  cd2a38         CALL 382A             
  6081  c9             RET                   

L02_6082:      ; vient de 02:6073
  6082  fe48           CP 48                 
  6084  200d           JR NZ,6093            
  6086  f1             POP AF                
  6087  d2485b         JP NC,5B48            
  608A  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  608E  c0             RET NZ                
  608F  cd3038         CALL 3830             
  6092  c9             RET                   

L02_6093:      ; vient de 02:6084
  6093  fed8           CP D8                 
  6095  201c           JR NZ,60B3            
  6097  f1             POP AF                
  6098  cda460         CALL 60A4             
  609B  cd5f58         CALL 585F             
  609E  cdb06b         CALL 6BB0             
  60A1  c3fa59         JP 59FA               

L02_60A4:      ; vient de 02:6098, 02:60B8
  60A4  fe04           CP 04                 
  60A6  2808           JR Z,60B0             
  60A8  cdfb16         CALL 16FB             
  60AB  fe05           CP 05                 
  60AD  c2b00e         JP NZ,0EB0            
L02_60B0:      ; vient de 02:60A6
  60B0  c3705f         JP 5F70               

L02_60B3:      ; vient de 02:6095
  60B3  fed9           CP D9                 
  60B5  2019           JR NZ,60D0            
  60B7  f1             POP AF                
  60B8  cda460         CALL 60A4             
  60BB  cd0858         CALL 5808             
  60BE  2b             DEC HL                
  60BF  7c             LD A,H                
  60C0  b5             OR L                  
  60C1  cabc0e         JP Z,0EBC             
  60C4  cd7258         CALL 5872             
  60C7  cd4022         CALL 2240             
  60CA  cdd66b         CALL 6BD6             
  60CD  c3fa59         JP 59FA               

L02_60D0:      ; vient de 02:60B5
  60D0  fe87           CP 87                 
  60D2  2005           JR NZ,60D9            
  60D4  f1             POP AF                
  60D5  cdd266         CALL 66D2             
  60D8  c9             RET                   

L02_60D9:      ; vient de 02:60D2
  60D9  c3b40e         JP 0EB4               

L02_60DC:      ; calcul de sub, 3 arguments ; vient de 02:6183
  60DC  cd6a14         CALL 146A             
L02_60DF:      ; vient de 02:60F6
  60DF  c29c0e         JP NZ,0E9C            
  60E2  cdda3c         CALL 3CDA             ; _CONVOP1
  60E5  dabc0e         JP C,0EBC             
  60E8  d5             PUSH DE               
  60E9  eb             EX DE,HL              
  60EA  cd601f         CALL 1F60             
  60ED  cdc063         CALL 63C0             
  60F0  cdb621         CALL 21B6             
  60F3  cd6a14         CALL 146A             
  60F6  20e7           JR NZ,60DF            
  60F8  cdda3c         CALL 3CDA             ; _CONVOP1
  60FB  d5             PUSH DE               
  60FC  cdb621         CALL 21B6             
  60FF  cdd10f         CALL 0FD1             
  6102  fe0c           CP 0C                 
  6104  c24462         JP NZ,6244            
  6107  cd0858         CALL 5808             
  610A  eb             EX DE,HL              
  610B  c1             POP BC                
  610C  e1             POP HL                
  610D  e5             PUSH HL               
  610E  2b             DEC HL                
  610F  09             ADD HL,BC             
  6110  da4462         JP C,6244             
  6113  eb             EX DE,HL              
  6114  ed52           SBC HL,DE             
  6116  dabc0e         JP C,0EBC             
  6119  cdf836         CALL 36F8             
  611C  03             INC BC                
  611D  09             ADD HL,BC             
  611E  ce00           ADC A,00              
  6120  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6123  cdd436         CALL 36D4             
  6126  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6129  cdce18         CALL 18CE             ; _inc_ptr_ahl
  612C  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  612F  e1             POP HL                
  6130  af             XOR A                 
  6131  cd3638         CALL 3836             
  6134  cddf10         CALL 10DF             ; _OP4TOOP1
L02_6137:      ; vient de 02:6241
  6137  c3fd59         JP 59FD               

L02_613A:      ; calcul de Solver, 3 arguments ; vient de 02:6236
  613A  cd1763         CALL 6317             
  613D  cd3c38         CALL 383C             
  6140  c9             RET                   

L02_6141:      ; calcule une fonction à 3 arguments ; vient de 00:38F0
  6141  cd2d17         CALL 172D             
  6144  217dd2         LD HL,D27D            
  6147  3600           LD (HL),00            
  6149  fefc           CP FC                 
  614B  2804           JR Z,6151             
  614D  fefd           CP FD                 
  614F  2030           JR NZ,6181            
L02_6151:      ; calcul de Sortx, 3 arguments ; calcul de Sorty, 3 arguments ; vient de 02:614B
  6151  f5             PUSH AF               
  6152  cdd10f         CALL 0FD1             
  6155  e61e           AND 1E                
  6157  fe04           CP 04                 
  6159  c2b00e         JP NZ,0EB0            
  615C  cd7e10         CALL 107E             ; _OP1TOOP4
  615F  cdb621         CALL 21B6             
  6162  cda621         CALL 21A6             
  6165  3a9fc0         LD A,(C09F)           ; _OP3
  6168  e61f           AND 1F                
  616A  cd5012         CALL 1250             
  616D  4f             LD C,A                
  616E  cdd10f         CALL 0FD1             
  6171  81             ADD A,C               
  6172  4f             LD C,A                
  6173  f1             POP AF                
  6174  fefc           CP FC                 
  6176  ca3056         JP Z,5630             
  6179  c5             PUSH BC               
  617A  cd3f14         CALL 143F             
  617D  c1             POP BC                
  617E  c33056         JP 5630               

L02_6181:      ; vient de 02:614F
  6181  fe1d           CP 1D                 
  6183  cadc60         JP Z,60DC             
  6186  fe2c           CP 2C                 
  6188  2024           JR NZ,61AE            
  618A  cd174c         CALL 4C17             
  618D  c9             RET                   

L02_618E:      ; utilisée seulement par du calcul de randNorm ; vient de 02:6200
  618E  cd1823         CALL 2318             
  6191  cdf836         CALL 36F8             
  6194  eb             EX DE,HL              
  6195  2ac0c0         LD HL,(C0C0)          ; _OP6
  6198  e5             PUSH HL               
  6199  cda769         CALL 69A7             
  619C  d1             POP DE                
  619D  13             INC DE                
  619E  ed53c0c0       LD (C0C0),DE          ; _OP6
  61A2  2ac2c0         LD HL,(C0C2)          ; _OP6EXPL
  61A5  b7             OR A                  
  61A6  ed52           SBC HL,DE             
  61A8  f5             PUSH AF               
  61A9  cdd123         CALL 23D1             
  61AC  f1             POP AF                
  61AD  c9             RET                   

L02_61AE:      ; vient de 02:6188
  61AE  fe85           CP 85                 
  61B0  c20f62         JP NZ,620F            
L02_61B3:      ; calcul de randNorm, 3 arguments ; calcul de randBin, 3 arguments ; vient de 02:6211
  61B3  f5             PUSH AF               
  61B4  cd9916         CALL 1699             
  61B7  cd4838         CALL 3848             
  61BA  cd7014         CALL 1470             
  61BD  c29c0e         JP NZ,0E9C            
  61C0  cdda3c         CALL 3CDA             ; _CONVOP1
  61C3  eb             EX DE,HL              
  61C4  22c2c0         LD (C0C2),HL          ; _OP6EXPL
  61C7  110100         LD DE,0001            
  61CA  ed53c0c0       LD (C0C0),DE          ; _OP6
  61CE  cd131f         CALL 1F13             
  61D1  eb             EX DE,HL              
  61D2  78             LD A,B                
  61D3  cdfe36         CALL 36FE             
  61D6  cde321         CALL 21E3             
  61D9  cd4022         CALL 2240             
  61DC  cd3622         CALL 2236             
  61DF  cd9c22         CALL 229C             
L02_61E2:      ; vient de 02:6203
  61E2  cd2117         CALL 1721             
  61E5  cde321         CALL 21E3             
  61E8  cd9c22         CALL 229C             
  61EB  f1             POP AF                
  61EC  f5             PUSH AF               
  61ED  fe84           CP 84                 
  61EF  2807           JR Z,61F8             
  61F1  380a           JR C,61FD             
  61F3  cd8c36         CALL 368C             
  61F6  1808           JR 6200               

L02_61F8:      ; vient de 02:61EF
  61F8  cd8636         CALL 3686             
  61FB  1803           JR 6200               

L02_61FD:      ; vient de 02:61F1
  61FD  cd9236         CALL 3692             
L02_6200:      ; vient de 02:61F6, 02:61FB
  6200  cd8e61         CALL 618E             
  6203  30dd           JR NC,61E2            
  6205  f1             POP AF                
  6206  cdf021         CALL 21F0             
  6209  cdf321         CALL 21F3             
  620C  c3db21         JP 21DB               

L02_620F:      ; vient de 02:61B0
  620F  fe84           CP 84                 
L02_6211:      ; calcul de randInt, 3 arguments ; vient de 02:6216
  6211  cab361         JP Z,61B3             
  6214  fe83           CP 83                 
  6216  28f9           JR Z,6211             
  6218  fe2a           CP 2A                 
  621A  282b           JR Z,6247             
  621C  fe2b           CP 2B                 
  621E  282d           JR Z,624D             
  6220  fe1a           CP 1A                 
  6222  cab262         JP Z,62B2             
  6225  fe19           CP 19                 
  6227  cabc62         JP Z,62BC             
  622A  fe1b           CP 1B                 
  622C  cac562         JP Z,62C5             
  622F  fe1c           CP 1C                 
  6231  caed63         JP Z,63ED             
  6234  fef2           CP F2                 
  6236  ca3a61         JP Z,613A             
  6239  fe25           CP 25                 
  623B  c2b40e         JP NZ,0EB4            
  623E  cd4d66         CALL 664D             
  6241  c33761         JP 6137               

L02_6244:      ; vient de 02:6104, 02:6110, 02:6268
  6244  c3b00e         JP 0EB0               

L02_6247:      ; calcul de der1, 3 arguments ; vient de 02:621A
  6247  fdcb0796       RES 2,(IY+7)          
  624B  1804           JR 6251               

L02_624D:      ; calcul de der2, 3 arguments ; vient de 02:621E
  624D  fdcb07d6       SET 2,(IY+7)          
L02_6251:      ; vient de 02:624B
  6251  fdcb075e       BIT 3,(IY+7)          
  6255  c2d90e         JP NZ,0ED9            
  6258  fdcb07de       SET 3,(IY+7)          
  625C  cdd121         CALL 21D1             
  625F  3a89c0         LD A,(C089)           ; _OP1
  6262  e61e           AND 1E                
  6264  2804           JR Z,626A             
  6266  fe04           CP 04                 
  6268  20da           JR NZ,6244            
L02_626A:      ; vient de 02:6264
  626A  cdcc21         CALL 21CC             
  626D  cd4522         CALL 2245             
  6270  cd4022         CALL 2240             
  6273  cd4522         CALL 2245             
  6276  df             RST 18                
  6277  cde910         CALL 10E9             ; _OP3TOOP1
  627A  cd1439         CALL 3914             
  627D  cdb621         CALL 21B6             
  6280  21a962         LD HL,62A9            
  6283  cd410f         CALL 0F41             
  6286  df             RST 18                
  6287  cde910         CALL 10E9             ; _OP3TOOP1
  628A  cdbe3d         CALL 3DBE             
  628D  cd7823         CALL 2378             
  6290  cd8155         CALL 5581             
  6293  cd670f         CALL 0F67             
L02_6296:      ; vient de 02:4CB5, 02:6689, 02:67EF, 02:687D
  6296  cdd10f         CALL 0FD1             
  6299  cdab66         CALL 66AB             
  629C  cdd121         CALL 21D1             
  629F  df             RST 18                
  62A0  cde910         CALL 10E9             ; _OP3TOOP1
  62A3  cd4e38         CALL 384E             
  62A6  c3b621         JP 21B6               

L02_62A9:      ; reprise après une erreur, filet posé en 02:6280 ; vient de 02:4C3F, 02:66A8
  62A9  cddb21         CALL 21DB             
L02_62AC:      ; vient de 02:6811, 02:7FFC
  62AC  cd4e38         CALL 384E             
  62AF  c3160f         JP 0F16               

L02_62B2:      ; calcul de rAdd, 3 arguments ; vient de 02:6222
  62B2  af             XOR A                 
  62B3  cd1564         CALL 6415             
  62B6  cd2f75         CALL 752F             
L02_62B9:      ; vient de 02:62C3, 02:62D0, 02:63F4
  62B9  c3fa59         JP 59FA               

L02_62BC:      ; calcul de rSwap, 3 arguments ; vient de 02:6227
  62BC  af             XOR A                 
  62BD  cd1564         CALL 6415             
  62C0  cdbd74         CALL 74BD             
  62C3  18f4           JR 62B9               

L02_62C5:      ; calcul de multR, 3 arguments ; vient de 02:622C
  62C5  df             RST 18                
  62C6  cdc711         CALL 11C7             ; _op1set1
  62C9  37             SCF                   
  62CA  cd1564         CALL 6415             
  62CD  cd8875         CALL 7588             
  62D0  18e7           JR 62B9               

L02_62D2:      ; calcule une fonction à 4 arguments ; vient de 00:38F6
  62D2  cd2d17         CALL 172D             
  62D5  217dd2         LD HL,D27D            
  62D8  3600           LD (HL),00            
  62DA  fe24           CP 24                 
  62DC  2007           JR NZ,62E5            
  62DE  df             RST 18                
  62DF  cdc711         CALL 11C7             ; _op1set1
  62E2  c3ae64         JP 64AE               

L02_62E5:      ; vient de 02:62DC
  62E5  fe28           CP 28                 
  62E7  cafa63         JP Z,63FA             
  62EA  fe29           CP 29                 
  62EC  caf763         JP Z,63F7             
  62EF  fe1c           CP 1C                 
  62F1  caed63         JP Z,63ED             
  62F4  fe26           CP 26                 
  62F6  2004           JR NZ,62FC            
  62F8  cd5438         CALL 3854             
  62FB  c9             RET                   

L02_62FC:      ; vient de 02:62F6
  62FC  fef2           CP F2                 
  62FE  202f           JR NZ,632F            
  6300  cda621         CALL 21A6             
  6303  cdd10f         CALL 0FD1             
  6306  fe04           CP 04                 
  6308  2014           JR NZ,631E            
  630A  cd3f14         CALL 143F             
  630D  cd1763         CALL 6317             
  6310  cd4522         CALL 2245             
  6313  cd5a38         CALL 385A             
  6316  c9             RET                   

L02_6317:      ; vient de 02:613A, 02:630D
  6317  cdd10f         CALL 0FD1             
  631A  2805           JR Z,6321             
  631C  fe04           CP 04                 
L02_631E:      ; vient de 02:6308
  631E  c2b00e         JP NZ,0EB0            
L02_6321:      ; vient de 02:631A
  6321  cd4f22         CALL 224F             
  6324  cd7823         CALL 2378             
  6327  d7             RST 10                
  6328  d4f016         CALL NC,16F0          
  632B  cdbe3d         CALL 3DBE             
  632E  c9             RET                   

L02_632F:      ; vient de 02:62FE
  632F  fe27           CP 27                 
  6331  2004           JR NZ,6337            
  6333  cd946e         CALL 6E94             
  6336  c9             RET                   

L02_6337:      ; vient de 02:6331
  6337  fefe           CP FE                 
  6339  c2b40e         JP NZ,0EB4            
  633C  cd8223         CALL 2382             
  633F  cdd623         CALL 23D6             
  6342  cd1e11         CALL 111E             ; _OP2TOOP1
  6345  cdd10f         CALL 0FD1             
  6348  cd835f         CALL 5F83             
  634B  2ac0c0         LD HL,(C0C0)          ; _OP6
  634E  cd451f         CALL 1F45             
  6351  cdc063         CALL 63C0             
  6354  cd4022         CALL 2240             
  6357  cdc711         CALL 11C7             ; _op1set1
  635A  cdf973         CALL 73F9             
  635D  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  6360  22c0c0         LD (C0C0),HL          ; _OP6
  6363  3e02           LD A,02               
  6365  cdc076         CALL 76C0             
  6368  cd2f23         CALL 232F             
  636B  cdbe3d         CALL 3DBE             
  636E  cd7823         CALL 2378             
  6371  cd9763         CALL 6397             
  6374  cde873         CALL 73E8             
  6377  37             SCF                   
  6378  cdc663         CALL 63C6             
  637B  cd8723         CALL 2387             
  637E  cd9763         CALL 6397             
  6381  cd6b7b         CALL 7B6B             
  6384  cd7473         CALL 7374             
  6387  af             XOR A                 
  6388  cdc663         CALL 63C6             
  638B  cdfa59         CALL 59FA             
  638E  111e00         LD DE,001E            
  6391  cd0222         CALL 2202             
  6394  c32112         JP 1221               ; _OP1SET0

L02_6397:      ; vient de 02:6371, 02:637E
  6397  cdca10         CALL 10CA             ; _OP1TOOP2
  639A  cd5423         CALL 2354             
  639D  cd0558         CALL 5805             
  63A0  22c8c0         LD (C0C8),HL          ; _OP6+8
  63A3  cd1e11         CALL 111E             ; _OP2TOOP1
  63A6  3a89c0         LD A,(C089)           ; _OP1
  63A9  cd6c38         CALL 386C             
  63AC  cd3b1c         CALL 1C3B             ; _FINDSYM
  63AF  d40520         CALL NC,2005          ; _delvar
  63B2  2ac0c0         LD HL,(C0C0)          ; _OP6
  63B5  cdf616         CALL 16F6             
  63B8  f5             PUSH AF               
  63B9  cc4a1f         CALL Z,1F4A           ; _CREATERMAT
  63BC  f1             POP AF                
  63BD  c4571f         CALL NZ,1F57          ; _CREATECMAT
L02_63C0:      ; 11 références
  63C0  eb             EX DE,HL              
  63C1  78             LD A,B                
  63C2  cd3a37         CALL 373A             
  63C5  c9             RET                   

L02_63C6:      ; utilisée seulement par du calcul de LU ; vient de 02:6378, 02:6388
  63C6  ed4bc8c0       LD BC,(C0C8)          ; _OP6+8
  63CA  f5             PUSH AF               
  63CB  180a           JR 63D7               

L02_63CD:      ; vient de 02:63D9
  63CD  0d             DEC C                 
  63CE  2805           JR Z,63D5             
  63D0  79             LD A,C                
  63D1  fe01           CP 01                 
  63D3  2002           JR NZ,63D7            
L02_63D5:      ; vient de 02:63CE
  63D5  f1             POP AF                
  63D6  c9             RET                   

L02_63D7:      ; vient de 02:63CB, 02:63D3
  63D7  41             LD B,C                
L02_63D8:      ; vient de 02:63E4
  63D8  05             DEC B                 
  63D9  28f2           JR Z,63CD             
  63DB  f1             POP AF                
  63DC  f5             PUSH AF               
  63DD  c5             PUSH BC               
  63DE  3806           JR C,63E6             
L02_63E0:      ; vient de 02:63EB
  63E0  cd5172         CALL 7251             
  63E3  c1             POP BC                
  63E4  18f2           JR 63D8               

L02_63E6:      ; vient de 02:63DE
  63E6  cdfb71         CALL 71FB             
  63E9  c1             POP BC                
  63EA  c5             PUSH BC               
  63EB  18f3           JR 63E0               

L02_63ED:      ; calcul de mRAdd, 3 arguments ; calcul de mRAdd, 4 arguments ; vient de 02:6231, 02:62F1
  63ED  37             SCF                   
  63EE  cd1564         CALL 6415             
  63F1  cd3275         CALL 7532             
  63F4  c3b962         JP 62B9               

L02_63F7:      ; calcul de fMax, 4 arguments ; vient de 02:62EC
  63F7  37             SCF                   
  63F8  1801           JR 63FB               

L02_63FA:      ; calcul de fMin, 4 arguments ; vient de 02:62E7
  63FA  af             XOR A                 
L02_63FB:      ; vient de 02:63F8
  63FB  f5             PUSH AF               
  63FC  cd9916         CALL 1699             
  63FF  cdaa10         CALL 10AA             ; _OP1TOOP3
  6402  cdb621         CALL 21B6             
  6405  cd9916         CALL 1699             
  6408  cf             RST 08                
  6409  cdcc21         CALL 21CC             
  640C  cdb621         CALL 21B6             
  640F  f1             POP AF                
  6410  0601           LD B,01               
  6412  c37e38         JP 387E               

L02_6415:      ; vient de 02:62B3, 02:62BD, 02:62CA, 02:63EE
  6415  f5             PUSH AF               
  6416  cd7d64         CALL 647D             
  6419  32c5c0         LD (C0C5),A           ; _OP6+5
  641C  cdb621         CALL 21B6             
  641F  cd7d64         CALL 647D             
  6422  32c4c0         LD (C0C4),A           ; _OP6+4
  6425  cdb621         CALL 21B6             
  6428  3a89c0         LD A,(C089)           ; _OP1
  642B  cb47           BIT 0,A               
  642D  2803           JR Z,6432             
  642F  cdfb16         CALL 16FB             
L02_6432:      ; vient de 02:642D
  6432  e61e           AND 1E                
  6434  fe06           CP 06                 
  6436  2042           JR NZ,647A            
  6438  f1             POP AF                
  6439  f5             PUSH AF               
  643A  3828           JR C,6464             
L02_643C:      ; vient de 02:6467, 02:6471, 02:6478
  643C  cdd957         CALL 57D9             
  643F  f5             PUSH AF               
  6440  3ac4c0         LD A,(C0C4)           ; _OP6+4
  6443  bc             CP H                  
  6444  3803           JR C,6449             
L02_6446:      ; vient de 02:644F
  6446  c2bc0e         JP NZ,0EBC            
L02_6449:      ; vient de 02:6444
  6449  3ac5c0         LD A,(C0C5)           ; _OP6+5
  644C  bc             CP H                  
  644D  3802           JR C,6451             
  644F  20f5           JR NZ,6446            
L02_6451:      ; vient de 02:644D
  6451  22c8c0         LD (C0C8),HL          ; _OP6+8
  6454  f1             POP AF                
  6455  2806           JR Z,645D             
  6457  cd3158         CALL 5831             
  645A  cd6b7b         CALL 7B6B             
L02_645D:      ; vient de 02:6455
  645D  f1             POP AF                
  645E  dcb621         CALL C,21B6           
  6461  c34022         JP 2240               

L02_6464:      ; vient de 02:643A
  6464  cdf616         CALL 16F6             
  6467  20d3           JR NZ,643C            
  6469  cd4f23         CALL 234F             
  646C  3a94c0         LD A,(C094)           ; _OP2
  646F  e61f           AND 1F                
  6471  28c9           JR Z,643C             
  6473  cdfb16         CALL 16FB             
  6476  fe01           CP 01                 
  6478  28c2           JR Z,643C             
L02_647A:      ; vient de 02:6436, 02:64A5
  647A  c3b00e         JP 0EB0               

L02_647D:      ; vient de 02:55C8, 02:55CF, 02:5BA4, 02:6416, 02:641F
  647D  cd6a14         CALL 146A             
  6480  2007           JR NZ,6489            
  6482  cdda3c         CALL 3CDA             ; _CONVOP1
  6485  7a             LD A,D                
  6486  b7             OR A                  
  6487  7b             LD A,E                
  6488  c8             RET Z                 
L02_6489:      ; vient de 02:6480
  6489  c3bc0e         JP 0EBC               

L02_648C:      ; vient de 02:5D07
  648C  78             LD A,B                
  648D  eb             EX DE,HL              
  648E  cd943d         CALL 3D94             
  6491  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6494  7a             LD A,D                
  6495  fe02           CP 02                 
  6497  c0             RET NZ                
  6498  cd8438         CALL 3884             ; _ABS_MOV10TOOP1_noset
  649B  cd8a38         CALL 388A             
  649E  af             XOR A                 
  649F  c9             RET                   

L02_64A0:      ; 6 références
  64A0  fe06           CP 06                 
  64A2  c8             RET Z                 
  64A3  fe07           CP 07                 
  64A5  20d3           JR NZ,647A            
  64A7  c3fb16         JP 16FB               

L02_64AA:      ; calcule une fonction à 5 arguments ; vient de 00:38FC
  64AA  fe24           CP 24                 
  64AC  2004           JR NZ,64B2            
L02_64AE:      ; calcul de seq, 5 arguments ; vient de 02:62E2
  64AE  cdd87e         CALL 7ED8             
  64B1  c9             RET                   

L02_64B2:      ; vient de 02:64AC
  64B2  fe21           CP 21                 
  64B4  203d           JR NZ,64F3            
  64B6  cdd621         CALL 21D6             
  64B9  cdd121         CALL 21D1             
  64BC  cdcc21         CALL 21CC             
  64BF  cdc721         CALL 21C7             
  64C2  cd4f22         CALL 224F             
  64C5  cdf664         CALL 64F6             
  64C8  cd1e11         CALL 111E             ; _OP2TOOP1
  64CB  cdf664         CALL 64F6             
  64CE  cde910         CALL 10E9             ; _OP3TOOP1
  64D1  cdf664         CALL 64F6             
  64D4  cddf10         CALL 10DF             ; _OP4TOOP1
  64D7  cdf664         CALL 64F6             
  64DA  cde410         CALL 10E4             ; _OP5TOOP1
  64DD  cdf664         CALL 64F6             
  64E0  cbba           RES 7,D               
  64E2  ed53dfc9       LD (C9DF),DE          
  64E6  37             SCF                   
  64E7  cd146e         CALL 6E14             
  64EA  cd9638         CALL 3896             
  64ED  113c00         LD DE,003C            
  64F0  c30222         JP 2202               

L02_64F3:      ; vient de 02:64B4
  64F3  c3b40e         JP 0EB4               

L02_64F6:      ; vient de 02:64C5, 02:64CB, 02:64D1, 02:64D7, 02:64DD
  64F6  cd9916         CALL 1699             
  64F9  c34f22         JP 224F               

L02_64FC:      ; vient de 02:53E8, 02:54C5
  64FC  cdfb16         CALL 16FB             
L02_64FF:      ; vient de 02:5222
  64FF  fe67           CP 67                 
  6501  c8             RET Z                 
  6502  fe76           CP 76                 
  6504  c8             RET Z                 
  6505  fe77           CP 77                 
  6507  c9             RET                   

L02_6508:      ; vient de 02:51F5, 02:5215, 02:53ED
  6508  cdfb16         CALL 16FB             
  650B  fe23           CP 23                 
  650D  c8             RET Z                 
  650E  fe33           CP 33                 
  6510  c8             RET Z                 
  6511  fe32           CP 32                 
  6513  c9             RET                   

L02_6514:      ; vient de 02:54BA, 02:54CE
  6514  cdb257         CALL 57B2             
  6517  19             ADD HL,DE             
  6518  7a             LD A,D                
  6519  bd             CP L                  
  651A  c2b80e         JP NZ,0EB8            
  651D  6b             LD L,E                
  651E  22c8c0         LD (C0C8),HL          ; _OP6+8
  6521  c9             RET                   

L02_6522:      ; vient de 02:5284, 02:529E, 02:530A, 02:5638, 02:5664
  6522  cd6c16         CALL 166C             
  6525  c0             RET NZ                
  6526  c3a40e         JP 0EA4               

L02_6529:      ; vient de 02:4F9D
  6529  d5             PUSH DE               
  652A  df             RST 18                
  652B  cd9840         CALL 4098             
  652E  cd0e11         CALL 110E             ; _OP1TOOP6
  6531  cd2223         CALL 2322             
  6534  cd9840         CALL 4098             
  6537  cdd210         CALL 10D2             ; _OP6TOOP2
  653A  cd1910         CALL 1019             
  653D  d1             POP DE                
  653E  cb42           BIT 0,D               
  6540  2801           JR Z,6543             
  6542  3f             CCF                   
L02_6543:      ; vient de 02:6540
  6543  f5             PUSH AF               
  6544  cde321         CALL 21E3             
  6547  f1             POP AF                
  6548  f5             PUSH AF               
  6549  d4e321         CALL NC,21E3          
  654C  f1             POP AF                
  654D  daf021         JP C,21F0             
  6550  c9             RET                   

L02_6551:      ; vient de 02:65F1, 02:65FC ; non atteint par le parcours
  6551  79             LD A,C                
  6552  fe44           CP 44                 
  6554  c2b00e         JP NZ,0EB0            
  6557  cd705f         CALL 5F70             
  655A  cdb257         CALL 57B2             
  655D  c2b80e         JP NZ,0EB8            
  6560  c9             RET                   

L02_6561:      ; vient de 00:3902, 02:65F6
  6561  f5             PUSH AF               
  6562  cd2112         CALL 1221             ; _OP1SET0
  6565  df             RST 18                
  6566  df             RST 18                
  6567  df             RST 18                
  6568  fdcb13be       RES 7,(IY+19)         
L02_656C:      ; vient de 02:65D2
  656C  cdc711         CALL 11C7             ; _op1set1
  656F  cdec36         CALL 36EC             
  6572  eb             EX DE,HL              
  6573  b7             OR A                  
  6574  2ac0c0         LD HL,(C0C0)          ; _OP6
  6577  c45369         CALL NZ,6953          
  657A  cddf15         CALL 15DF             
  657D  c2ed0e         JP NZ,0EED            
  6580  cd7c14         CALL 147C             
  6583  2804           JR Z,6589             
  6585  fdcb13fe       SET 7,(IY+19)         
L02_6589:      ; vient de 02:6583
  6589  df             RST 18                
  658A  cd7023         CALL 2370             
  658D  f7             RST 30                
  658E  cdbd23         CALL 23BD             
  6591  cd4b69         CALL 694B             
  6594  f1             POP AF                
  6595  f5             PUSH AF               
  6596  e6fe           AND FE                
  6598  fe02           CP 02                 
  659A  ccda39         CALL Z,39DA           ; _LNX
  659D  cd4f23         CALL 234F             
  65A0  ef             RST 28                
  65A1  cd8223         CALL 2382             
  65A4  f7             RST 30                
  65A5  cdd623         CALL 23D6             
  65A8  f1             POP AF                
  65A9  f5             PUSH AF               
  65AA  381a           JR C,65C6             
  65AC  2ac0c0         LD HL,(C0C0)          ; _OP6
  65AF  cd4469         CALL 6944             
  65B2  f1             POP AF                
  65B3  f5             PUSH AF               
  65B4  e6fd           AND FD                
  65B6  fe01           CP 01                 
  65B8  ccda39         CALL Z,39DA           ; _LNX
  65BB  cd4f23         CALL 234F             
  65BE  ef             RST 28                
  65BF  cd1d23         CALL 231D             
  65C2  f7             RST 30                
  65C3  cde823         CALL 23E8             
L02_65C6:      ; vient de 02:65AA
  65C6  cdf321         CALL 21F3             
  65C9  2ac0c0         LD HL,(C0C0)          ; _OP6
  65CC  2b             DEC HL                
  65CD  22c0c0         LD (C0C0),HL          ; _OP6
  65D0  7c             LD A,H                
  65D1  b5             OR L                  
  65D2  2098           JR NZ,656C            
  65D4  cdd621         CALL 21D6             
  65D7  cddb21         CALL 21DB             
  65DA  cd1611         CALL 1116             ; _OP1TOOP5
  65DD  cda439         CALL 39A4             ; _FPDIV
  65E0  f1             POP AF                
  65E1  daf321         JP C,21F3             
  65E4  cd7e10         CALL 107E             ; _OP1TOOP4
  65E7  cddb21         CALL 21DB             
  65EA  cd0e11         CALL 110E             ; _OP1TOOP6
  65ED  cda439         CALL 39A4             ; _FPDIV
  65F0  c9             RET                   

  65F1  cd5165         CALL 6551             
  65F4  af             XOR A                 
  65F5  37             SCF                   
  65F6  cd6165         CALL 6561             
L02_65F9:      ; vient de 02:6620 ; non atteint par le parcours
  65F9  c3fd59         JP 59FD               

  65FC  cd5165         CALL 6551             
  65FF  fdcb159e       RES 3,(IY+21)         
  6603  fdcb15e6       SET 4,(IY+21)         
  6607  cdec36         CALL 36EC             
  660A  cda238         CALL 38A2             
  660D  cda838         CALL 38A8             
  6610  fdcb15a6       RES 4,(IY+21)         
  6614  cdaa10         CALL 10AA             ; _OP1TOOP3
  6617  cddb21         CALL 21DB             
  661A  d7             RST 10                
  661B  cbfe           SET 7,(HL)            
  661D  cde910         CALL 10E9             ; _OP3TOOP1
  6620  18d7           JR 65F9               

  6622  cdae38         CALL 38AE             
  6625  c9             RET                   

  6626  cdb438         CALL 38B4             
  6629  c9             RET                   

  662A  cdaa10         CALL 10AA             ; _OP1TOOP3
  662D  cd8710         CALL 1087             ; _OP2TOOP4
  6630  cd1910         CALL 1019             
  6633  dae910         JP C,10E9             ; _OP3TOOP1
  6636  c3df10         JP 10DF               ; _OP4TOOP1

  6639  cdaa10         CALL 10AA             ; _OP1TOOP3
  663C  cd8710         CALL 1087             ; _OP2TOOP4
  663F  cd1910         CALL 1019             
  6642  dadf10         JP C,10DF             ; _OP4TOOP1
  6645  c3e910         JP 10E9               ; _OP3TOOP1

  6648  3adec9         LD A,(C9DE)           
  664B  1804           JR 6651               

L02_664D:      ; vient de 02:623E
  664D  3adec9         LD A,(C9DE)           
  6650  3c             INC A                 
L02_6651:      ; vient de 02:664B
  6651  f5             PUSH AF               
  6652  cdd10f         CALL 0FD1             
  6655  fe0a           CP 0A                 
  6657  d2b00e         JP NC,0EB0            
  665A  cdab66         CALL 66AB             
  665D  cd4a23         CALL 234A             
  6660  df             RST 18                
  6661  cde910         CALL 10E9             ; _OP3TOOP1
  6664  f1             POP AF                
  6665  fe04           CP 04                 
  6667  cad90e         JP Z,0ED9             
  666A  32dec9         LD (C9DE),A           
  666D  cd1439         CALL 3914             
  6670  cdb621         CALL 21B6             
  6673  21a066         LD HL,66A0            
  6676  cd410f         CALL 0F41             
  6679  df             RST 18                
  667A  cde910         CALL 10E9             ; _OP3TOOP1
  667D  cdbe3d         CALL 3DBE             
  6680  cd7823         CALL 2378             
  6683  cd3839         CALL 3938             
  6686  cd1a17         CALL 171A             
  6689  cd9662         CALL 6296             
  668C  cd670f         CALL 0F67             
  668F  cdd121         CALL 21D1             
  6692  df             RST 18                
  6693  cde910         CALL 10E9             ; _OP3TOOP1
  6696  cdd716         CALL 16D7             
  6699  21dec9         LD HL,C9DE            
  669C  35             DEC (HL)              
  669D  c3b621         JP 21B6               

L02_66A0:      ; reprise après une erreur, filet posé en 02:6673
  66A0  af             XOR A                 
  66A1  32dec9         LD (C9DE),A           
  66A4  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  66A8  c3a962         JP 62A9               

L02_66AB:      ; vient de 02:4C89, 02:6299, 02:665A
  66AB  e61e           AND 1E                
  66AD  c8             RET Z                 
  66AE  cd6c16         CALL 166C             
  66B1  c8             RET Z                 
  66B2  cd4f22         CALL 224F             
  66B5  210000         LD HL,0000            
  66B8  cd131f         CALL 1F13             
  66BB  cddf10         CALL 10DF             ; _OP4TOOP1
  66BE  cdbe3d         CALL 3DBE             
  66C1  c9             RET                   

L02_66C2:      ; vient de 02:6796
  66C2  d7             RST 10                
  66C3  eb             EX DE,HL              
  66C4  78             LD A,B                
  66C5  cd943d         CALL 3D94             
  66C8  7a             LD A,D                
  66C9  b3             OR E                  
  66CA  2836           JR Z,6702             
  66CC  c9             RET                   

L02_66CD:      ; vient de 00:3680
  66CD  3adec9         LD A,(C9DE)           
  66D0  1804           JR 66D6               

L02_66D2:      ; vient de 02:60D5
  66D2  3adec9         LD A,(C9DE)           
  66D5  3c             INC A                 
L02_66D6:      ; vient de 02:66D0
  66D6  f5             PUSH AF               
  66D7  cd4f23         CALL 234F             
  66DA  3a96c0         LD A,(C096)           ; _OP2EXPL
  66DD  fe51           CP 51                 
  66DF  c28167         JP NZ,6781            
  66E2  cd0201         CALL 0102             
  66E5  ca8167         JP Z,6781             
  66E8  3ab4c1         LD A,(C1B4)           
  66EB  fe19           CP 19                 
  66ED  ca8167         JP Z,6781             
  66F0  fdcb1666       BIT 4,(IY+22)         
  66F4  c28167         JP NZ,6781            
  66F7  cdc019         CALL 19C0             
  66FA  2006           JR NZ,6702            
  66FC  fdcb0246       BIT 0,(IY+2)          ; plotflags/grfmodeflags
  6700  287f           JR Z,6781             
L02_6702:      ; vient de 02:66CA, 02:66FA
  6702  c3d50e         JP 0ED5               

L02_6705:      ; vient de 02:67BE
  6705  cd1439         CALL 3914             
  6708  cd7823         CALL 2378             
  670B  cdd10f         CALL 0FD1             
  670E  fe04           CP 04                 
  6710  ca1468         JP Z,6814             
  6713  f1             POP AF                
  6714  210368         LD HL,6803            
  6717  cd410f         CALL 0F41             
  671A  fe04           CP 04                 
  671C  cad90e         JP Z,0ED9             
  671F  32dec9         LD (C9DE),A           
  6722  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  6726  fdcb03ae       RES 5,(IY+3)          ; graphflags
  672A  cd7823         CALL 2378             
  672D  cd4f22         CALL 224F             
  6730  cd7823         CALL 2378             
  6733  cdbe3d         CALL 3DBE             
  6736  cd5636         CALL 3656             
  6739  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  673D  cd5c36         CALL 365C             
  6740  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  6744  cd8723         CALL 2387             
  6747  3a8dc0         LD A,(C08D)           ; _OP1+4
  674A  d630           SUB 30                
  674C  f5             PUSH AF               
  674D  3e08           LD A,08               
  674F  cd6236         CALL 3662             
  6752  cd6836         CALL 3668             
  6755  2a8dd2         LD HL,(D28D)          
  6758  22a8d1         LD (D1A8),HL          
  675B  cd6e36         CALL 366E             
  675E  f1             POP AF                
  675F  c610           ADD A,10              
  6761  21aed1         LD HL,D1AE            
  6764  0601           LD B,01               
  6766  cd7436         CALL 3674             
  6769  cd7a36         CALL 367A             
  676C  cd1a17         CALL 171A             
  676F  cd9916         CALL 1699             
  6772  cd1216         CALL 1612             
  6775  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  6779  2aa8d1         LD HL,(D1A8)          
  677C  228dd2         LD (D28D),HL          
  677F  186e           JR 67EF               

L02_6781:      ; vient de 02:66DF, 02:66E5, 02:66ED, 02:66F4, 02:6700
  6781  df             RST 18                
  6782  cdd10f         CALL 0FD1             
  6785  280c           JR Z,6793             
  6787  cb47           BIT 0,A               
  6789  c2b00e         JP NZ,0EB0            
  678C  fe04           CP 04                 
  678E  2803           JR Z,6793             
  6790  c3b00e         JP 0EB0               

L02_6793:      ; vient de 02:6785, 02:678E
  6793  cd7823         CALL 2378             
  6796  cdc266         CALL 66C2             
  6799  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  679C  26c1           LD H,C1               
  679E  fe72           CP 72                 
  67A0  2812           JR Z,67B4             
  67A2  2678           LD H,78               
  67A4  fe79           CP 79                 
  67A6  2007           JR NZ,67AF            
  67A8  3a8cc0         LD A,(C08C)           ; _OP1M
  67AB  fe74           CP 74                 
  67AD  2005           JR NZ,67B4            
L02_67AF:      ; vient de 02:67A6
  67AF  2674           LD H,74               
  67B1  3a8bc0         LD A,(C08B)           ; _OP1EXPL
L02_67B4:      ; vient de 02:67A0, 02:67AD
  67B4  2e01           LD L,01               
  67B6  228ac0         LD (C08A),HL          ; _OP1EXPM
  67B9  cd4f22         CALL 224F             
  67BC  fe51           CP 51                 
  67BE  ca0567         JP Z,6705             
  67C1  cd1439         CALL 3914             
  67C4  cd7823         CALL 2378             
  67C7  cdd10f         CALL 0FD1             
  67CA  fe04           CP 04                 
  67CC  2846           JR Z,6814             
  67CE  f1             POP AF                
  67CF  210368         LD HL,6803            
  67D2  cd410f         CALL 0F41             
  67D5  fe04           CP 04                 
  67D7  cad90e         JP Z,0ED9             
  67DA  32dec9         LD (C9DE),A           
  67DD  cd4f22         CALL 224F             
  67E0  cd7823         CALL 2378             
  67E3  cdbe3d         CALL 3DBE             
  67E6  cd8723         CALL 2387             
  67E9  cd3839         CALL 3938             
  67EC  cd1a17         CALL 171A             
L02_67EF:      ; vient de 02:677F
  67EF  cd9662         CALL 6296             
  67F2  cd670f         CALL 0F67             
L02_67F5:      ; vient de 02:6880
  67F5  111400         LD DE,0014            
  67F8  cd0222         CALL 2202             
  67FB  21dec9         LD HL,C9DE            
  67FE  35             DEC (HL)              
  67FF  c9             RET                   

L02_6800:      ; reprise après une erreur, filet posé en 02:6828
  6800  cdf321         CALL 21F3             
L02_6803:      ; reprise après une erreur, filets posés en 02:67CF, 02:6815, 02:6714
  6803  af             XOR A                 
  6804  32dec9         LD (C9DE),A           
  6807  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
  680B  cddb21         CALL 21DB             
  680E  cdf021         CALL 21F0             
  6811  c3ac62         JP 62AC               

L02_6814:      ; vient de 02:6710, 02:67CC
  6814  f1             POP AF                
  6815  210368         LD HL,6803            
  6818  cd410f         CALL 0F41             
  681B  cddf68         CALL 68DF             
  681E  2294c0         LD (C094),HL          ; _OP2
  6821  ed5396c0       LD (C096),DE          ; _OP2EXPL
  6825  cd670f         CALL 0F67             
  6828  210068         LD HL,6800            
  682B  cd410f         CALL 0F41             
  682E  ed5b96c0       LD DE,(C096)          ; _OP2EXPL
  6832  2a94c0         LD HL,(C094)          ; _OP2
  6835  d5             PUSH DE               
  6836  e5             PUSH HL               
  6837  cd2523         CALL 2325             
  683A  3a8bc0         LD A,(C08B)           ; _OP1EXPL
  683D  fe51           CP 51                 
  683F  2842           JR Z,6883             
L02_6841:      ; vient de 02:686A
  6841  cd8723         CALL 2387             
  6844  d7             RST 10                
  6845  78             LD A,B                
  6846  e1             POP HL                
  6847  e5             PUSH HL               
  6848  cd5369         CALL 6953             
  684B  cd4f22         CALL 224F             
  684E  cd8723         CALL 2387             
  6851  cdbe3d         CALL 3DBE             
  6854  cd2523         CALL 2325             
  6857  cd3839         CALL 3938             
  685A  cd1a17         CALL 171A             
  685D  cdd10f         CALL 0FD1             
  6860  c2b00e         JP NZ,0EB0            
  6863  e1             POP HL                
  6864  cdff68         CALL 68FF             
  6867  2807           JR Z,6870             
  6869  d5             PUSH DE               
  686A  18d5           JR 6841               

L02_686C:      ; vient de 02:68DA
  686C  fdcb0286       RES 0,(IY+2)          ; plotflags/grfmodeflags
L02_6870:      ; vient de 02:6867
  6870  cd670f         CALL 0F67             
  6873  f1             POP AF                
  6874  cd8723         CALL 2387             
  6877  cdd716         CALL 16D7             
  687A  cddb21         CALL 21DB             
  687D  cd9662         CALL 6296             
  6880  c3f567         JP 67F5               

L02_6883:      ; vient de 02:683F
  6883  fdcb02c6       SET 0,(IY+2)          ; plotflags/grfmodeflags
  6887  fdcb03ae       RES 5,(IY+3)          ; graphflags
  688B  3e08           LD A,08               
  688D  cd6236         CALL 3662             
  6890  cd6836         CALL 3668             
  6893  2a8dd2         LD HL,(D28D)          
  6896  22a8d1         LD (D1A8),HL          
L02_6899:      ; vient de 02:68DD
  6899  cd8723         CALL 2387             
  689C  d7             RST 10                
  689D  78             LD A,B                
  689E  e1             POP HL                
  689F  e5             PUSH HL               
  68A0  cd5369         CALL 6953             
  68A3  df             RST 18                
  68A4  cd8723         CALL 2387             
  68A7  cdbe3d         CALL 3DBE             
  68AA  cd5636         CALL 3656             
  68AD  cd5c36         CALL 365C             
  68B0  cd2523         CALL 2325             
  68B3  3a8dc0         LD A,(C08D)           ; _OP1+4
  68B6  d630           SUB 30                
  68B8  f5             PUSH AF               
  68B9  cd6e36         CALL 366E             
  68BC  f1             POP AF                
  68BD  c610           ADD A,10              
  68BF  21aed1         LD HL,D1AE            
  68C2  0601           LD B,01               
  68C4  cd7436         CALL 3674             
  68C7  cd1a17         CALL 171A             
  68CA  cdd10f         CALL 0FD1             
  68CD  c2b00e         JP NZ,0EB0            
  68D0  2aa8d1         LD HL,(D1A8)          
  68D3  228dd2         LD (D28D),HL          
  68D6  e1             POP HL                
  68D7  cdff68         CALL 68FF             
  68DA  2890           JR Z,686C             
  68DC  d5             PUSH DE               
  68DD  18ba           JR 6899               

L02_68DF:      ; vient de 02:681B
  68DF  fe03           CP 03                 
  68E1  cad90e         JP Z,0ED9             
  68E4  32dec9         LD (C9DE),A           
  68E7  d7             RST 10                
  68E8  eb             EX DE,HL              
  68E9  78             LD A,B                
  68EA  cd943d         CALL 3D94             
  68ED  7a             LD A,D                
  68EE  b3             OR E                  
  68EF  cabc0e         JP Z,0EBC             
  68F2  d5             PUSH DE               
  68F3  eb             EX DE,HL              
  68F4  cd131f         CALL 1F13             
  68F7  cd4022         CALL 2240             
  68FA  d1             POP DE                
  68FB  210100         LD HL,0001            
  68FE  c9             RET                   

L02_68FF:      ; vient de 02:6864, 02:68D7
  68FF  e5             PUSH HL               
  6900  cdaa10         CALL 10AA             ; _OP1TOOP3
  6903  cd5423         CALL 2354             
  6906  d7             RST 10                
  6907  c5             PUSH BC               
  6908  d5             PUSH DE               
  6909  cde910         CALL 10E9             ; _OP3TOOP1
  690C  d1             POP DE                
  690D  f1             POP AF                
  690E  e1             POP HL                
  690F  e5             PUSH HL               
  6910  cda769         CALL 69A7             
  6913  d1             POP DE                
  6914  c1             POP BC                
  6915  e1             POP HL                
  6916  e5             PUSH HL               
  6917  c5             PUSH BC               
  6918  b7             OR A                  
  6919  ed52           SBC HL,DE             
  691B  c8             RET Z                 
  691C  13             INC DE                
  691D  c9             RET                   

L02_691E:      ; vient de 02:6AA5, 02:6ACB
  691E  eb             EX DE,HL              
  691F  cdf836         CALL 36F8             
  6922  eb             EX DE,HL              
L02_6923:      ; 6 références
  6923  f5             PUSH AF               
  6924  d5             PUSH DE               
  6925  2b             DEC HL                
  6926  cdbd0f         CALL 0FBD             
  6929  eb             EX DE,HL              
  692A  e1             POP HL                
  692B  f1             POP AF                
  692C  cdce18         CALL 18CE             ; _inc_ptr_ahl
  692F  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6932  f5             PUSH AF               
  6933  e5             PUSH HL               
  6934  cd211c         CALL 1C21             ; _GETB_AHL
  6937  47             LD B,A                
  6938  e1             POP HL                
  6939  f1             POP AF                
  693A  19             ADD HL,DE             
  693B  ce00           ADC A,00              
  693D  cb40           BIT 0,B               
  693F  c8             RET Z                 
  6940  19             ADD HL,DE             
  6941  ce00           ADC A,00              
  6943  c9             RET                   

L02_6944:      ; vient de 02:65AF
  6944  eb             EX DE,HL              
  6945  cdd436         CALL 36D4             
  6948  eb             EX DE,HL              
  6949  1808           JR 6953               

L02_694B:      ; vient de 00:36C2, 02:4EE6, 02:6591, 02:6B66
  694B  2ac0c0         LD HL,(C0C0)          ; _OP6
L02_694E:      ; 10 références
  694E  eb             EX DE,HL              
  694F  cdf836         CALL 36F8             
L02_6952:      ; vient de 02:698E
  6952  eb             EX DE,HL              
L02_6953:      ; vient de 00:389C, 02:6577, 02:6848, 02:68A0, 02:6949
  6953  cd2369         CALL 6923             
  6956  1189c0         LD DE,C089            ; adresse de _OP1
L02_6959:      ; vient de 02:6985, 02:699D
  6959  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  695C  ed5396c3       LD (C396),DE          
  6960  af             XOR A                 
  6961  3295c3         LD (C395),A           ; _ABS_DEST_ADDR
  6964  c5             PUSH BC               
  6965  cd0e36         CALL 360E             ; _ABS_MOV10B
  6968  c1             POP BC                
  6969  cb40           BIT 0,B               
  696B  c8             RET Z                 
  696C  2a96c3         LD HL,(C396)          
  696F  23             INC HL                
  6970  2296c3         LD (C396),HL          
  6973  cd0e36         CALL 360E             ; _ABS_MOV10B
  6976  c9             RET                   

L02_6977:      ; vient de 00:363E
  6977  2ac0c0         LD HL,(C0C0)          ; _OP6
L02_697A:      ; vient de 00:3644
  697A  eb             EX DE,HL              
  697B  cdf836         CALL 36F8             
  697E  eb             EX DE,HL              
  697F  cd2369         CALL 6923             
  6982  1194c0         LD DE,C094            ; adresse de _OP2
  6985  18d2           JR 6959               

L02_6987:      ; vient de 00:36C8, 02:4EF3
  6987  2ac4c0         LD HL,(C0C4)          ; _OP6+4
L02_698A:      ; vient de 00:364A
  698A  eb             EX DE,HL              
  698B  cdec36         CALL 36EC             
  698E  18c2           JR 6952               

L02_6990:      ; vient de 02:4FC4
  6990  cdf836         CALL 36F8             
  6993  eb             EX DE,HL              
  6994  2ac0c0         LD HL,(C0C0)          ; _OP6
  6997  cd2369         CALL 6923             
  699A  119fc0         LD DE,C09F            ; adresse de _OP3
  699D  18ba           JR 6959               

L02_699F:      ; vient de 00:36CE, 02:4F2C
  699F  2ac8c0         LD HL,(C0C8)          ; _OP6+8
L02_69A2:      ; 7 références
  69A2  eb             EX DE,HL              
  69A3  cdd436         CALL 36D4             
  69A6  eb             EX DE,HL              
L02_69A7:      ; vient de 00:3842, 02:6199, 02:6910
  69A7  cd2369         CALL 6923             
  69AA  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  69AD  cd1216         CALL 1612             
  69B0  cd1436         CALL 3614             ; _ABS_MOVFROP1
  69B3  3a89c0         LD A,(C089)           ; _OP1
  69B6  e601           AND 01                
  69B8  c8             RET Z                 
  69B9  2194c0         LD HL,C094            ; adresse de _OP2
  69BC  2293c3         LD (C393),HL          
  69BF  cd0e36         CALL 360E             ; _ABS_MOV10B
  69C2  c9             RET                   

L02_69C3:      ; utilisée seulement par du calcul de sortD ; vient de 02:5C34
  69C3  3e02           LD A,02               
  69C5  1801           JR 69C8               

L02_69C7:      ; utilisée seulement par du calcul de sortA ; vient de 02:5C19
  69C7  af             XOR A                 
L02_69C8:      ; vient de 02:567E, 02:69C5
  69C8  f5             PUSH AF               
  69C9  cd1a36         CALL 361A             
  69CC  e5             PUSH HL               
  69CD  110100         LD DE,0001            
  69D0  cd2036         CALL 3620             
  69D3  e1             POP HL                
  69D4  f1             POP AF                
  69D5  fe02           CP 02                 
  69D7  2877           JR Z,6A50             
  69D9  329fc0         LD (C09F),A           ; _OP3
  69DC  010100         LD BC,0001            
  69DF  1863           JR 6A44               

L02_69E1:      ; vient de 02:6A47
  69E1  e5             PUSH HL               
  69E2  c5             PUSH BC               
  69E3  cd2636         CALL 3626             
  69E6  44             LD B,H                
  69E7  4d             LD C,L                
  69E8  e1             POP HL                
  69E9  e5             PUSH HL               
  69EA  b7             OR A                  
  69EB  ed42           SBC HL,BC             
  69ED  2852           JR Z,6A41             
  69EF  09             ADD HL,BC             
  69F0  c5             PUSH BC               
  69F1  e5             PUSH HL               
  69F2  e5             PUSH HL               
  69F3  cda46a         CALL 6AA4             
  69F6  3a9fc0         LD A,(C09F)           ; _OP3
  69F9  b7             OR A                  
  69FA  2831           JR Z,6A2D             
  69FC  cdf836         CALL 36F8             
  69FF  32a0c0         LD (C0A0),A           ; _OP3EXPM
  6A02  22a1c0         LD (C0A1),HL          ; _OP3EXPL
  6A05  cdec36         CALL 36EC             
  6A08  cdfe36         CALL 36FE             
  6A0B  e1             POP HL                
  6A0C  e1             POP HL                
  6A0D  c1             POP BC                
  6A0E  cd926a         CALL 6A92             
  6A11  3a9fc0         LD A,(C09F)           ; _OP3
  6A14  fe03           CP 03                 
  6A16  2015           JR NZ,6A2D            
  6A18  cdf836         CALL 36F8             
  6A1B  32a0c0         LD (C0A0),A           ; _OP3EXPM
  6A1E  22a1c0         LD (C0A1),HL          ; _OP3EXPL
  6A21  cdd436         CALL 36D4             
  6A24  cdfe36         CALL 36FE             
  6A27  e1             POP HL                
  6A28  e1             POP HL                
  6A29  c1             POP BC                
  6A2A  cd926a         CALL 6A92             
L02_6A2D:      ; vient de 02:69FA, 02:6A16
  6A2D  c1             POP BC                
L02_6A2E:      ; vient de 02:6A3B
  6A2E  03             INC BC                
  6A2F  c5             PUSH BC               
  6A30  cd2636         CALL 3626             
  6A33  c1             POP BC                
  6A34  d1             POP DE                
  6A35  cd0701         CALL 0107             
  6A38  2803           JR Z,6A3D             
  6A3A  d5             PUSH DE               
  6A3B  18f1           JR 6A2E               

L02_6A3D:      ; vient de 02:6A38
  6A3D  e1             POP HL                
  6A3E  cd2c36         CALL 362C             
L02_6A41:      ; vient de 02:69ED
  6A41  c1             POP BC                
  6A42  03             INC BC                
  6A43  e1             POP HL                
L02_6A44:      ; vient de 02:69DF
  6A44  2b             DEC HL                
  6A45  7c             LD A,H                
  6A46  b5             OR L                  
  6A47  2098           JR NZ,69E1            
L02_6A49:      ; vient de 02:6A90
  6A49  cddb21         CALL 21DB             
  6A4C  d7             RST 10                
  6A4D  cbfe           SET 7,(HL)            
  6A4F  c9             RET                   

L02_6A50:      ; vient de 02:69D7
  6A50  229fc0         LD (C09F),HL          ; _OP3
  6A53  44             LD B,H                
  6A54  4d             LD C,L                
  6A55  1834           JR 6A8B               

L02_6A57:      ; vient de 02:6A8E
  6A57  e5             PUSH HL               
  6A58  c5             PUSH BC               
  6A59  cd2636         CALL 3626             
  6A5C  44             LD B,H                
  6A5D  4d             LD C,L                
  6A5E  2a9fc0         LD HL,(C09F)          ; _OP3
  6A61  d1             POP DE                
  6A62  d5             PUSH DE               
  6A63  b7             OR A                  
  6A64  ed52           SBC HL,DE             
  6A66  23             INC HL                
  6A67  b7             OR A                  
  6A68  ed42           SBC HL,BC             
  6A6A  281c           JR Z,6A88             
  6A6C  09             ADD HL,BC             
  6A6D  c5             PUSH BC               
  6A6E  e5             PUSH HL               
  6A6F  cda46a         CALL 6AA4             
  6A72  010000         LD BC,0000            
L02_6A75:      ; vient de 02:6A82
  6A75  03             INC BC                
  6A76  c5             PUSH BC               
  6A77  cd2636         CALL 3626             
  6A7A  c1             POP BC                
  6A7B  d1             POP DE                
  6A7C  cd0701         CALL 0107             
  6A7F  2803           JR Z,6A84             
  6A81  d5             PUSH DE               
  6A82  18f1           JR 6A75               

L02_6A84:      ; vient de 02:6A7F
  6A84  e1             POP HL                
  6A85  cd2c36         CALL 362C             
L02_6A88:      ; vient de 02:6A6A
  6A88  c1             POP BC                
  6A89  0b             DEC BC                
  6A8A  e1             POP HL                
L02_6A8B:      ; vient de 02:6A55
  6A8B  2b             DEC HL                
  6A8C  7c             LD A,H                
  6A8D  b5             OR L                  
  6A8E  20c7           JR NZ,6A57            
  6A90  18b7           JR 6A49               

L02_6A92:      ; vient de 02:6A0E, 02:6A2A
  6A92  d1             POP DE                
  6A93  c5             PUSH BC               
  6A94  e5             PUSH HL               
  6A95  e5             PUSH HL               
  6A96  d5             PUSH DE               
  6A97  cda46a         CALL 6AA4             
  6A9A  3aa0c0         LD A,(C0A0)           ; _OP3EXPM
  6A9D  2aa1c0         LD HL,(C0A1)          ; _OP3EXPL
  6AA0  cdfe36         CALL 36FE             
  6AA3  c9             RET                   

L02_6AA4:      ; vient de 02:69F3, 02:6A6F, 02:6A97
  6AA4  c5             PUSH BC               
  6AA5  cd1e69         CALL 691E             
  6AA8  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6AAB  d1             POP DE                
  6AAC  f5             PUSH AF               
  6AAD  e5             PUSH HL               
  6AAE  d5             PUSH DE               
  6AAF  af             XOR A                 
  6AB0  2189c0         LD HL,C089            ; adresse de _OP1
  6AB3  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6AB6  210a00         LD HL,000A            
  6AB9  cb40           BIT 0,B               
  6ABB  2801           JR Z,6ABE             
  6ABD  29             ADD HL,HL             
L02_6ABE:      ; vient de 02:6ABB
  6ABE  e5             PUSH HL               
  6ABF  cd3638         CALL 3836             
  6AC2  c1             POP BC                
  6AC3  d1             POP DE                
  6AC4  e1             POP HL                
  6AC5  f1             POP AF                
  6AC6  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6AC9  eb             EX DE,HL              
  6ACA  c5             PUSH BC               
  6ACB  cd1e69         CALL 691E             
  6ACE  c1             POP BC                
  6ACF  f5             PUSH AF               
  6AD0  e5             PUSH HL               
  6AD1  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6AD4  af             XOR A                 
  6AD5  60             LD H,B                
  6AD6  69             LD L,C                
  6AD7  c5             PUSH BC               
  6AD8  cd3638         CALL 3836             
  6ADB  c1             POP BC                
  6ADC  e1             POP HL                
  6ADD  f1             POP AF                
  6ADE  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6AE1  af             XOR A                 
  6AE2  2189c0         LD HL,C089            ; adresse de _OP1
  6AE5  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6AE8  60             LD H,B                
  6AE9  69             LD L,C                
  6AEA  cd3638         CALL 3836             
  6AED  c9             RET                   

  6AEE  af             XOR A                 
  6AEF  1802           JR 6AF3               

  6AF1  db 3Eh,01h

L02_6AF3:      ; vient de 02:6AEF, 02:6B4E
  6AF3  32c6c0         LD (C0C6),A           ; _OP6+6
  6AF6  22c4c0         LD (C0C4),HL          ; _OP6+4
  6AF9  e5             PUSH HL               
  6AFA  c5             PUSH BC               
  6AFB  cd4e69         CALL 694E             
  6AFE  cdc90f         CALL 0FC9             
  6B01  ccc240         CALL Z,40C2           
  6B04  cd1611         CALL 1116             ; _OP1TOOP5
L02_6B07:      ; vient de 02:6B31, 02:6B38, 02:6B3A
  6B07  cd2117         CALL 1721             
  6B0A  c1             POP BC                
  6B0B  e1             POP HL                
L02_6B0C:      ; vient de 02:6B44
  6B0C  b7             OR A                  
  6B0D  ed42           SBC HL,BC             
  6B0F  2004           JR NZ,6B15            
  6B11  2ac4c0         LD HL,(C0C4)          ; _OP6+4
  6B14  c9             RET                   

L02_6B15:      ; vient de 02:6B0F
  6B15  09             ADD HL,BC             
  6B16  23             INC HL                
  6B17  e5             PUSH HL               
  6B18  c5             PUSH BC               
  6B19  cd4e69         CALL 694E             
  6B1C  cdc90f         CALL 0FC9             
  6B1F  ccc240         CALL Z,40C2           
  6B22  cd7e10         CALL 107E             ; _OP1TOOP4
  6B25  cdb210         CALL 10B2             ; _OP5TOOP2
  6B28  3ac6c0         LD A,(C0C6)           ; _OP6+6
  6B2B  b7             OR A                  
  6B2C  2007           JR NZ,6B35            
  6B2E  cd1910         CALL 1019             
  6B31  30d4           JR NC,6B07            
  6B33  1807           JR 6B3C               

L02_6B35:      ; vient de 02:6B2C
  6B35  cd1910         CALL 1019             
  6B38  38cd           JR C,6B07             
  6B3A  28cb           JR Z,6B07             
L02_6B3C:      ; vient de 02:6B33
  6B3C  cdee10         CALL 10EE             ; _OP4TOOP5
  6B3F  c1             POP BC                
  6B40  e1             POP HL                
  6B41  22c4c0         LD (C0C4),HL          ; _OP6+4
  6B44  18c6           JR 6B0C               

L02_6B46:      ; vient de 00:37BE
  6B46  af             XOR A                 
L02_6B47:      ; vient de 02:6B56
  6B47  210100         LD HL,0001            
  6B4A  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  6B4E  cdf36a         CALL 6AF3             
  6B51  c34e69         JP 694E               

L02_6B54:      ; vient de 00:37C4
  6B54  3e01           LD A,01               
  6B56  18ef           JR 6B47               

  6B58  cdc711         CALL 11C7             ; _op1set1
  6B5B  3e70           LD A,70               
  6B5D  1805           JR 6B64               

L02_6B5F:      ; vient de 00:37B8
  6B5F  cd2112         CALL 1221             ; _OP1SET0
  6B62  3e60           LD A,60               
L02_6B64:      ; vient de 02:6B5D
  6B64  f5             PUSH AF               
L02_6B65:      ; vient de 02:6B71
  6B65  df             RST 18                
  6B66  cd4b69         CALL 694B             
  6B69  f1             POP AF                
  6B6A  f5             PUSH AF               
  6B6B  cd294d         CALL 4D29             
  6B6E  cd816b         CALL 6B81             
  6B71  20f2           JR NZ,6B65            
  6B73  f1             POP AF                
  6B74  c9             RET                   

L02_6B75:      ; vient de 00:3728, 02:5319, 02:5D3E
  6B75  2ac0c0         LD HL,(C0C0)          ; _OP6
L02_6B78:      ; vient de 02:6B7E
  6B78  cda269         CALL 69A2             
  6B7B  cd816b         CALL 6B81             
  6B7E  20f8           JR NZ,6B78            
  6B80  c9             RET                   

L02_6B81:      ; vient de 02:6B6E, 02:6B7B, 02:6BDA, 02:6C2A
  6B81  2ac0c0         LD HL,(C0C0)          ; _OP6
  6B84  2b             DEC HL                
  6B85  7c             LD A,H                
  6B86  b5             OR L                  
  6B87  22c0c0         LD (C0C0),HL          ; _OP6
  6B8A  c9             RET                   

L02_6B8B:      ; vient de 00:3650
  6B8B  cd3236         CALL 3632             
  6B8E  210140         LD HL,4001            
  6B91  228ac0         LD (C08A),HL          ; _OP1EXPM
L02_6B94:      ; vient de 02:6BAE
  6B94  3e04           LD A,04               
  6B96  3289c0         LD (C089),A           ; _OP1
  6B99  d601           SUB 01                
  6B9B  3e00           LD A,00               
  6B9D  cdc63b         CALL 3BC6             
  6BA0  d8             RET C                 
  6BA1  d7             RST 10                
  6BA2  cd0520         CALL 2005             ; _delvar
  6BA5  210000         LD HL,0000            
  6BA8  cd181f         CALL 1F18             ; _CREATERLIST
  6BAB  cddf10         CALL 10DF             ; _OP4TOOP1
  6BAE  18e4           JR 6B94               

L02_6BB0:      ; vient de 02:609E
  6BB0  210100         LD HL,0001            
  6BB3  e5             PUSH HL               
  6BB4  cd4e69         CALL 694E             
L02_6BB7:      ; vient de 02:6BD4
  6BB7  e1             POP HL                
  6BB8  e5             PUSH HL               
  6BB9  cda269         CALL 69A2             
  6BBC  e1             POP HL                
  6BBD  ed5bc0c0       LD DE,(C0C0)          ; _OP6
  6BC1  cd0701         CALL 0107             
  6BC4  c8             RET Z                 
  6BC5  23             INC HL                
  6BC6  e5             PUSH HL               
  6BC7  cd9222         CALL 2292             
  6BCA  e1             POP HL                
  6BCB  e5             PUSH HL               
  6BCC  cd4e69         CALL 694E             
  6BCF  3e60           LD A,60               
  6BD1  cd294d         CALL 4D29             
  6BD4  18e1           JR 6BB7               

L02_6BD6:      ; vient de 02:60CA
  6BD6  210100         LD HL,0001            
  6BD9  e5             PUSH HL               
L02_6BDA:      ; vient de 02:6BF7
  6BDA  cd816b         CALL 6B81             
  6BDD  e1             POP HL                
  6BDE  c8             RET Z                 
  6BDF  23             INC HL                
  6BE0  e5             PUSH HL               
  6BE1  cd4e69         CALL 694E             
  6BE4  cd9222         CALL 2292             
  6BE7  e1             POP HL                
  6BE8  e5             PUSH HL               
  6BE9  2b             DEC HL                
  6BEA  e5             PUSH HL               
  6BEB  cd4e69         CALL 694E             
  6BEE  3e61           LD A,61               
  6BF0  cd294d         CALL 4D29             
  6BF3  e1             POP HL                
  6BF4  cda269         CALL 69A2             
  6BF7  18e1           JR 6BDA               

L02_6BF9:      ; vient de 02:5276
  6BF9  110000         LD DE,0000            
  6BFC  cd106c         CALL 6C10             
  6BFF  e5             PUSH HL               
  6C00  cdec36         CALL 36EC             
  6C03  cdfe36         CALL 36FE             
  6C06  e1             POP HL                
  6C07  ed5bc4c0       LD DE,(C0C4)          ; _OP6+4
  6C0B  ed53c0c0       LD (C0C0),DE          ; _OP6
  6C0F  eb             EX DE,HL              
L02_6C10:      ; vient de 02:6BFC
  6C10  210000         LD HL,0000            
L02_6C13:      ; vient de 02:6C30
  6C13  23             INC HL                
  6C14  e5             PUSH HL               
  6C15  13             INC DE                
  6C16  d5             PUSH DE               
  6C17  cd4e69         CALL 694E             
  6C1A  cdf616         CALL 16F6             
  6C1D  2806           JR Z,6C25             
  6C1F  cdc90f         CALL 0FC9             
  6C22  c4ee0f         CALL NZ,0FEE          
L02_6C25:      ; vient de 02:6C1D
  6C25  e1             POP HL                
  6C26  e5             PUSH HL               
  6C27  cda269         CALL 69A2             
  6C2A  cd816b         CALL 6B81             
  6C2D  d1             POP DE                
  6C2E  e1             POP HL                
  6C2F  c8             RET Z                 
  6C30  18e1           JR 6C13               

L02_6C32:      ; vient de 02:44BB
  6C32  cd6514         CALL 1465             
  6C35  c8             RET Z                 
  6C36  cd1611         CALL 1116             ; _OP1TOOP5
  6C39  cd0611         CALL 1106             ; _OP2TOOP6
  6C3C  cd1310         CALL 1013             
  6C3F  ca2112         JP Z,1221             ; _OP1SET0
  6C42  f5             PUSH AF               
  6C43  cde410         CALL 10E4             ; _OP5TOOP1
  6C46  f1             POP AF                
  6C47  3839           JR C,6C82             
  6C49  cdd210         CALL 10D2             ; _OP6TOOP2
  6C4C  af             XOR A                 
  6C4D  3293c0         LD (C093),A           ; _OP1EXT
  6C50  329ec0         LD (C09E),A           ; _OP2EXT
  6C53  cdcc35         CALL 35CC             
  6C56  2100fc         LD HL,FC00            
  6C59  b7             OR A                  
  6C5A  eb             EX DE,HL              
  6C5B  ed52           SBC HL,DE             
  6C5D  e5             PUSH HL               
  6C5E  0e00           LD C,00               
L02_6C60:      ; vient de 02:6C63, 02:6C66, 02:6C77
  6C60  cdb913         CALL 13B9             
  6C63  30fb           JR NC,6C60            
  6C65  0d             DEC C                 
  6C66  f2606c         JP P,6C60             
  6C69  cd3b13         CALL 133B             
  6C6C  e1             POP HL                
  6C6D  7c             LD A,H                
  6C6E  b5             OR L                  
  6C6F  2808           JR Z,6C79             
  6C71  2b             DEC HL                
  6C72  e5             PUSH HL               
  6C73  cd8b12         CALL 128B             
  6C76  4f             LD C,A                
  6C77  18e7           JR 6C60               

L02_6C79:      ; vient de 02:6C6F
  6C79  2a95c0         LD HL,(C095)          ; _OP2EXPM
  6C7C  228ac0         LD (C08A),HL          ; _OP1EXPM
  6C7F  cd1619         CALL 1916             
L02_6C82:      ; vient de 02:6C47
  6C82  cd6014         CALL 1460             
  6C85  c8             RET Z                 
  6C86  3ab5c0         LD A,(C0B5)           ; _OP5
  6C89  3289c0         LD (C089),A           ; _OP1
  6C8C  cdd210         CALL 10D2             ; _OP6TOOP2
  6C8F  3a89c0         LD A,(C089)           ; _OP1
  6C92  2194c0         LD HL,C094            ; adresse de _OP2
  6C95  ae             XOR (HL)              
  6C96  e680           AND 80                
  6C98  c4c23f         CALL NZ,3FC2          ; _FPADD
  6C9B  c9             RET                   

L02_6C9C:      ; vient de 02:6CF7
  6C9C  cd7614         CALL 1476             
  6C9F  2803           JR Z,6CA4             
L02_6CA1:      ; vient de 02:6CA7, 02:6CAF, 02:6CB4, 02:6CBC
  6CA1  c39c0e         JP 0E9C               

L02_6CA4:      ; vient de 02:6C9F
  6CA4  cdd915         CALL 15D9             
  6CA7  20f8           JR NZ,6CA1            
  6CA9  2195c0         LD HL,C095            ; adresse de _OP2EXPM
  6CAC  cd7f14         CALL 147F             
  6CAF  20f0           JR NZ,6CA1            
  6CB1  cd1517         CALL 1715             
  6CB4  30eb           JR NC,6CA1            
  6CB6  2a95c0         LD HL,(C095)          ; _OP2EXPM
  6CB9  b7             OR A                  
  6CBA  ed52           SBC HL,DE             
  6CBC  30e3           JR NC,6CA1            
  6CBE  cd6014         CALL 1460             
  6CC1  2007           JR NZ,6CCA            
  6CC3  cd6514         CALL 1465             
  6CC6  c8             RET Z                 
  6CC7  c31e11         JP 111E               ; _OP2TOOP1

L02_6CCA:      ; vient de 02:6CC1
  6CCA  cd6514         CALL 1465             
  6CCD  c8             RET Z                 
L02_6CCE:      ; vient de 02:6CEE
  6CCE  cda439         CALL 39A4             ; _FPDIV
  6CD1  cd043a         CALL 3A04             ; _FRAC
  6CD4  ef             RST 28                
  6CD5  cd7d11         CALL 117D             ; _OP2TOOP3
  6CD8  21571b         LD HL,1B57            
  6CDB  cd9411         CALL 1194             ; _MOV10TOOP2
  6CDE  f7             RST 30                
  6CDF  cf             RST 08                
  6CE0  cd043a         CALL 3A04             ; _FRAC
  6CE3  cd5c17         CALL 175C             
  6CE6  cf             RST 08                
  6CE7  cde910         CALL 10E9             ; _OP3TOOP1
  6CEA  cd6514         CALL 1465             
  6CED  c8             RET Z                 
  6CEE  18de           JR 6CCE               

  6CF0  cd7e10         CALL 107E             ; _OP1TOOP4
  6CF3  ef             RST 28                
  6CF4  cd4414         CALL 1444             
  6CF7  cd9c6c         CALL 6C9C             
  6CFA  cd6014         CALL 1460             
  6CFD  c8             RET Z                 
  6CFE  cf             RST 08                
  6CFF  cddf10         CALL 10DF             ; _OP4TOOP1
  6D02  cda439         CALL 39A4             ; _FPDIV
  6D05  c9             RET                   

L02_6D06:      ; vient de 00:37CA, 02:5DB3
  6D06  cd7c14         CALL 147C             
  6D09  2809           JR Z,6D14             
  6D0B  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6D0E  1104fc         LD DE,FC04            
  6D11  b7             OR A                  
  6D12  ed52           SBC HL,DE             
L02_6D14:      ; vient de 02:6D09
  6D14  d2fd6d         JP NC,6DFD            
  6D17  19             ADD HL,DE             
  6D18  110b00         LD DE,000B            
  6D1B  b7             OR A                  
  6D1C  ed52           SBC HL,DE             
  6D1E  e5             PUSH HL               
  6D1F  119cc2         LD DE,C29C            
  6D22  cd9a11         CALL 119A             ; _MOVFROP1
  6D25  cd9a11         CALL 119A             ; _MOVFROP1
  6D28  cdc711         CALL 11C7             ; _op1set1
  6D2B  cd1611         CALL 1116             ; _OP1TOOP5
  6D2E  11b0c2         LD DE,C2B0            
  6D31  cd9a11         CALL 119A             ; _MOVFROP1
  6D34  af             XOR A                 
  6D35  328cc0         LD (C08C),A           ; _OP1M
  6D38  cd9a11         CALL 119A             ; _MOVFROP1
  6D3B  cd0e11         CALL 110E             ; _OP1TOOP6
L02_6D3E:      ; vient de 02:6DC1
  6D3E  21a6c2         LD HL,C2A6            
  6D41  e7             RST 20                
  6D42  21571b         LD HL,1B57            
  6D45  cd9411         CALL 1194             ; _MOV10TOOP2
  6D48  3a89c0         LD A,(C089)           ; _OP1
  6D4B  3294c0         LD (C094),A           ; _OP2
  6D4E  f7             RST 30                
  6D4F  cf             RST 08                
  6D50  cd043a         CALL 3A04             ; _FRAC
  6D53  cd5c17         CALL 175C             
  6D56  cd7e10         CALL 107E             ; _OP1TOOP4
  6D59  cf             RST 08                
  6D5A  21a6c2         LD HL,C2A6            
  6D5D  e7             RST 20                
  6D5E  cd8c39         CALL 398C             ; _FPSUB
  6D61  11a6c2         LD DE,C2A6            
  6D64  cd9a11         CALL 119A             ; _MOVFROP1
  6D67  cdda10         CALL 10DA             ; _OP6TOOP1
  6D6A  cd9010         CALL 1090             ; _OP4TOOP2
  6D6D  ef             RST 28                
  6D6E  21b0c2         LD HL,C2B0            
  6D71  cd9411         CALL 1194             ; _MOV10TOOP2
  6D74  f7             RST 30                
  6D75  2a8ac0         LD HL,(C08A)          ; _OP1EXPM
  6D78  1104fc         LD DE,FC04            
  6D7B  b7             OR A                  
  6D7C  ed52           SBC HL,DE             
  6D7E  3044           JR NC,6DC4            
  6D80  cd2d14         CALL 142D             
  6D83  11b0c2         LD DE,C2B0            
  6D86  cd9a11         CALL 119A             ; _MOVFROP1
  6D89  cde410         CALL 10E4             ; _OP5TOOP1
  6D8C  cd9010         CALL 1090             ; _OP4TOOP2
  6D8F  ef             RST 28                
  6D90  21bac2         LD HL,C2BA            
  6D93  cd9411         CALL 1194             ; _MOV10TOOP2
  6D96  f7             RST 30                
  6D97  cd2814         CALL 1428             
  6D9A  11bac2         LD DE,C2BA            
  6D9D  cd9a11         CALL 119A             ; _MOVFROP1
  6DA0  21a6c2         LD HL,C2A6            
  6DA3  e7             RST 20                
  6DA4  cdef11         CALL 11EF             ; _OP2SET1
  6DA7  21fcfb         LD HL,FBFC            
  6DAA  2295c0         LD (C095),HL          ; _OP2EXPM
  6DAD  cd1310         CALL 1013             
  6DB0  3812           JR C,6DC4             
  6DB2  2810           JR Z,6DC4             
  6DB4  21a6c2         LD HL,C2A6            
  6DB7  e7             RST 20                
  6DB8  cdf839         CALL 39F8             ; _FPRECIP
  6DBB  11a6c2         LD DE,C2A6            
  6DBE  cd9a11         CALL 119A             ; _MOVFROP1
  6DC1  c33e6d         JP 6D3E               

L02_6DC4:      ; vient de 02:6D7E, 02:6DB0, 02:6DB2
  6DC4  cdd210         CALL 10D2             ; _OP6TOOP2
  6DC7  cd6514         CALL 1465             
  6DCA  282c           JR Z,6DF8             
  6DCC  cde410         CALL 10E4             ; _OP5TOOP1
  6DCF  cda439         CALL 39A4             ; _FPDIV
  6DD2  cd8e3d         CALL 3D8E             
  6DD5  219cc2         LD HL,C29C            
  6DD8  cd9411         CALL 1194             ; _MOV10TOOP2
  6DDB  f7             RST 30                
  6DDC  cdef11         CALL 11EF             ; _OP2SET1
  6DDF  e1             POP HL                
  6DE0  2295c0         LD (C095),HL          ; _OP2EXPM
  6DE3  cd1310         CALL 1013             
  6DE6  3011           JR NC,6DF9            
  6DE8  cde410         CALL 10E4             ; _OP5TOOP1
  6DEB  cdd210         CALL 10D2             ; _OP6TOOP2
  6DEE  cde515         CALL 15E5             
  6DF1  2189c0         LD HL,C089            ; adresse de _OP1
  6DF4  ae             XOR (HL)              
  6DF5  77             LD (HL),A             
  6DF6  b7             OR A                  
  6DF7  c9             RET                   

L02_6DF8:      ; vient de 02:6DCA
  6DF8  f1             POP AF                
L02_6DF9:      ; vient de 02:6DE6
  6DF9  219cc2         LD HL,C29C            
  6DFC  e7             RST 20                
L02_6DFD:      ; vient de 02:6D14
  6DFD  37             SCF                   
  6DFE  c9             RET                   

L02_6DFF:      ; vient de 02:6E2C
  6DFF  f1             POP AF                
  6E00  3867           JR C,6E69             
  6E02  cd4e6e         CALL 6E4E             
  6E05  2008           JR NZ,6E0F            
  6E07  183a           JR 6E43               

L02_6E09:      ; vient de 02:6E1E
  6E09  f1             POP AF                
  6E0A  3037           JR NC,6E43            
  6E0C  cd5a6e         CALL 6E5A             
L02_6E0F:      ; vient de 02:6E05
  6E0F  c29c0e         JP NZ,0E9C            
  6E12  1855           JR 6E69               

L02_6E14:      ; vient de 00:3890, 02:64E7
  6E14  f5             PUSH AF               
  6E15  cd1a39         CALL 391A             
  6E18  cdd235         CALL 35D2             
  6E1B  cd546e         CALL 6E54             
  6E1E  28e9           JR Z,6E09             
  6E20  cdaa10         CALL 10AA             ; _OP1TOOP3
  6E23  cd3239         CALL 3932             
  6E26  cdd835         CALL 35D8             
  6E29  cd546e         CALL 6E54             
  6E2C  28d1           JR Z,6DFF             
  6E2E  cda210         CALL 10A2             ; _OP3TOOP2
  6E31  cda439         CALL 39A4             ; _FPDIV
  6E34  cd7e10         CALL 107E             ; _OP1TOOP4
  6E37  f1             POP AF                
  6E38  3828           JR C,6E62             
  6E3A  cd4e6e         CALL 6E4E             
  6E3D  cd9010         CALL 1090             ; _OP4TOOP2
  6E40  cda439         CALL 39A4             ; _FPDIV
L02_6E43:      ; vient de 02:6E07, 02:6E0A
  6E43  cdde35         CALL 35DE             
  6E46  f7             RST 30                
  6E47  cd1216         CALL 1612             
  6E4A  cde435         CALL 35E4             
  6E4D  c9             RET                   

L02_6E4E:      ; vient de 02:6E02, 02:6E3A
  6E4E  cd9638         CALL 3896             
  6E51  cdea35         CALL 35EA             
L02_6E54:      ; vient de 02:6E1B, 02:6E29, 02:6E60
  6E54  cd8c39         CALL 398C             ; _FPSUB
  6E57  c36014         JP 1460               

L02_6E5A:      ; vient de 02:6E0C, 02:6E62
  6E5A  cdf035         CALL 35F0             
  6E5D  cdde35         CALL 35DE             
  6E60  18f2           JR 6E54               

L02_6E62:      ; vient de 02:6E38
  6E62  cd5a6e         CALL 6E5A             
  6E65  cd9010         CALL 1090             ; _OP4TOOP2
  6E68  ef             RST 28                
L02_6E69:      ; vient de 02:6E00, 02:6E12
  6E69  cdea35         CALL 35EA             
  6E6C  f7             RST 30                
  6E6D  cd1216         CALL 1612             
  6E70  cdf635         CALL 35F6             
  6E73  c9             RET                   

  6E74  cd1910         CALL 1019             
  6E77  300a           JR NC,6E83            
L02_6E79:      ; vient de 02:6E7F, 02:6E81, 02:6E8D
  6E79  c3c711         JP 11C7               ; _op1set1

L02_6E7C:      ; vient de 00:36B6
  6E7C  cd1910         CALL 1019             
  6E7F  38f8           JR C,6E79             
  6E81  28f6           JR Z,6E79             
L02_6E83:      ; vient de 02:6E77, 02:6E89, 02:6E8B
  6E83  c32112         JP 1221               ; _OP1SET0

  6E86  cd1910         CALL 1019             
  6E89  28f8           JR Z,6E83             
L02_6E8B:      ; vient de 02:6E92
  6E8B  38f6           JR C,6E83             
  6E8D  18ea           JR 6E79               

L02_6E8F:      ; vient de 00:36BC
  6E8F  cd1910         CALL 1019             
  6E92  18f7           JR 6E8B               

L02_6E94:      ; arc : intégrale de √(1+der1(...)²) par la routine de fnInt ; vient de 00:3860, 02:6333
  6E94  fdcb074e       BIT 1,(IY+7)          
  6E98  c2d90e         JP NZ,0ED9            
  6E9B  df             RST 18                
  6E9C  cd2523         CALL 2325             
  6E9F  cdd10f         CALL 0FD1             
  6EA2  cd4c17         CALL 174C             
  6EA5  c2b00e         JP NZ,0EB0            
  6EA8  210800         LD HL,0008            
  6EAB  cd1a24         CALL 241A             
  6EAE  d7             RST 10                
  6EAF  eb             EX DE,HL              
  6EB0  78             LD A,B                
  6EB1  22f8c9         LD (C9F8),HL          
  6EB4  32f7c9         LD (C9F7),A           
  6EB7  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6EBA  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6EBD  47             LD B,A                
  6EBE  e5             PUSH HL               
  6EBF  cd211c         CALL 1C21             ; _GETB_AHL
  6EC2  b7             OR A                  
  6EC3  5f             LD E,A                
  6EC4  78             LD A,B                
  6EC5  e1             POP HL                
  6EC6  281e           JR Z,6EE6             
  6EC8  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6ECB  1600           LD D,00               
  6ECD  19             ADD HL,DE             
  6ECE  ce00           ADC A,00              
  6ED0  cd943d         CALL 3D94             
  6ED3  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6ED6  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6ED9  eb             EX DE,HL              
  6EDA  010800         LD BC,0008            
  6EDD  b7             OR A                  
  6EDE  ed42           SBC HL,BC             
  6EE0  eb             EX DE,HL              
  6EE1  cd523d         CALL 3D52             
  6EE4  1803           JR 6EE9               

L02_6EE6:      ; vient de 02:6EC6
  6EE6  cdce18         CALL 18CE             ; _inc_ptr_ahl
L02_6EE9:      ; vient de 02:6EE4
  6EE9  eb             EX DE,HL              
  6EEA  210800         LD HL,0008            
  6EED  cd481d         CALL 1D48             
  6EF0  eb             EX DE,HL              
  6EF1  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6EF4  af             XOR A                 
  6EF5  215b19         LD HL,195B            
  6EF8  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6EFB  210800         LD HL,0008            
  6EFE  cd3638         CALL 3836             
  6F01  cd5470         CALL 7054             
  6F04  cd8723         CALL 2387             
  6F07  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6F0A  c604           ADD A,04              
  6F0C  6f             LD L,A                
  6F0D  2600           LD H,00               
  6F0F  e5             PUSH HL               
  6F10  cd1a24         CALL 241A             
  6F13  d5             PUSH DE               
  6F14  3af7c9         LD A,(C9F7)           
  6F17  2af8c9         LD HL,(C9F8)          
  6F1A  cd943d         CALL 3D94             
  6F1D  cdd718         CALL 18D7             ; _dec_ptr_ahl
  6F20  42             LD B,D                
  6F21  4b             LD C,E                
  6F22  d1             POP DE                
  6F23  c5             PUSH BC               
  6F24  09             ADD HL,BC             
  6F25  ce00           ADC A,00              
  6F27  010900         LD BC,0009            
  6F2A  09             ADD HL,BC             
  6F2B  ce00           ADC A,00              
  6F2D  eb             EX DE,HL              
  6F2E  cd481d         CALL 1D48             
  6F31  eb             EX DE,HL              
  6F32  f5             PUSH AF               
  6F33  e5             PUSH HL               
  6F34  cd8018         CALL 1880             ; _load_ram_ahl
  6F37  362f           LD (HL),2F            
  6F39  e1             POP HL                
  6F3A  f1             POP AF                
  6F3B  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6F3E  cd656f         CALL 6F65             
  6F41  cdfc35         CALL 35FC             
  6F44  11114a         LD DE,4A11            
  6F47  cd523d         CALL 3D52             
  6F4A  e1             POP HL                
  6F4B  c1             POP BC                
  6F4C  09             ADD HL,BC             
  6F4D  010800         LD BC,0008            
  6F50  09             ADD HL,BC             
  6F51  eb             EX DE,HL              
  6F52  3af7c9         LD A,(C9F7)           
  6F55  2af8c9         LD HL,(C9F8)          
  6F58  cd523d         CALL 3D52             
  6F5B  cdb621         CALL 21B6             
L02_6F5E:      ; vient de 02:6FD2
  6F5E  cd5438         CALL 3854             
  6F61  c9             RET                   

L02_6F62:      ; vient de 02:6FAD, 02:700C, 02:7032
  6F62  cdfc35         CALL 35FC             
L02_6F65:      ; vient de 02:6F3E
  6F65  f5             PUSH AF               
  6F66  e5             PUSH HL               
  6F67  cd8018         CALL 1880             ; _load_ram_ahl
  6F6A  0632           LD B,32               
  6F6C  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6F6F  80             ADD A,B               
  6F70  77             LD (HL),A             
  6F71  218bc0         LD HL,C08B            ; adresse de _OP1EXPL
  6F74  af             XOR A                 
  6F75  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6F78  e1             POP HL                
  6F79  f1             POP AF                
  6F7A  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6F7D  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6F80  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6F83  6f             LD L,A                
  6F84  2600           LD H,00               
  6F86  af             XOR A                 
  6F87  cd3638         CALL 3836             
  6F8A  c9             RET                   

L02_6F8B:      ; vient de 00:3602
  6F8B  cdca10         CALL 10CA             ; _OP1TOOP2
  6F8E  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  6F91  3c             INC A                 
  6F92  87             ADD A,A               
  6F93  c611           ADD A,11              
  6F95  cdd56f         CALL 6FD5             
  6F98  216719         LD HL,1967            
  6F9B  af             XOR A                 
  6F9C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6F9F  210800         LD HL,0008            
  6FA2  cd3638         CALL 3836             
  6FA5  cd5470         CALL 7054             
  6FA8  3e79           LD A,79               
  6FAA  328bc0         LD (C08B),A           ; _OP1EXPL
  6FAD  cd626f         CALL 6F62             
  6FB0  216f19         LD HL,196F            
  6FB3  af             XOR A                 
  6FB4  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  6FB7  210500         LD HL,0005            
  6FBA  cd3638         CALL 3836             
  6FBD  cdcb16         CALL 16CB             
L02_6FC0:      ; vient de 02:7051
  6FC0  cdd621         CALL 21D6             
  6FC3  cdd121         CALL 21D1             
  6FC6  cd4022         CALL 2240             
  6FC9  cd4f22         CALL 224F             
  6FCC  cd4522         CALL 2245             
  6FCF  cd1e11         CALL 111E             ; _OP2TOOP1
  6FD2  c35e6f         JP 6F5E               

L02_6FD5:      ; vient de 02:6F95, 02:7022
  6FD5  6f             LD L,A                
  6FD6  2600           LD H,00               
  6FD8  23             INC HL                
  6FD9  cd741f         CALL 1F74             
  6FDC  eb             EX DE,HL              
  6FDD  78             LD A,B                
  6FDE  22f8c9         LD (C9F8),HL          
  6FE1  32f7c9         LD (C9F7),A           
  6FE4  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6FE7  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6FEA  f5             PUSH AF               
  6FEB  e5             PUSH HL               
  6FEC  cd8018         CALL 1880             ; _load_ram_ahl
  6FEF  3600           LD (HL),00            
  6FF1  e1             POP HL                
  6FF2  f1             POP AF                
  6FF3  cdce18         CALL 18CE             ; _inc_ptr_ahl
  6FF6  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  6FF9  af             XOR A                 
  6FFA  216319         LD HL,1963            
  6FFD  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7000  210400         LD HL,0004            
  7003  cd3638         CALL 3836             
  7006  cd5470         CALL 7054             
  7009  cd1e11         CALL 111E             ; _OP2TOOP1
  700C  cd626f         CALL 6F62             
  700F  c9             RET                   

L02_7010:      ; vient de 00:3608
  7010  cdca10         CALL 10CA             ; _OP1TOOP2
  7013  3a8ac0         LD A,(C08A)           ; _OP1EXPM
  7016  3c             INC A                 
  7017  87             ADD A,A               
  7018  c60d           ADD A,0D              
  701A  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  701E  2802           JR Z,7022             
  7020  c60a           ADD A,0A              
L02_7022:      ; vient de 02:701E
  7022  cdd56f         CALL 6FD5             
  7025  217419         LD HL,1974            
  7028  af             XOR A                 
  7029  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  702C  210700         LD HL,0007            
  702F  cd3638         CALL 3836             
  7032  cd626f         CALL 6F62             
  7035  fdcb0056       BIT 2,(IY+0)          ; trigdeg (trigflags)
  7039  280a           JR Z,7045             
  703B  217b19         LD HL,197B            
  703E  af             XOR A                 
  703F  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7042  cd0e36         CALL 360E             ; _ABS_MOV10B
L02_7045:      ; vient de 02:7039
  7045  cdfc35         CALL 35FC             
  7048  11114a         LD DE,4A11            
  704B  cd523d         CALL 3D52             
  704E  cdb416         CALL 16B4             
  7051  c3c06f         JP 6FC0               

L02_7054:      ; remplace der1 par nDer dans l'expression construite, en mode dxNDer ; vient de 02:6F01, 02:6FA5, 02:7006
  7054  fdcb0846       BIT 0,(IY+8)          
  7058  c8             RET Z                 
  7059  cdfc35         CALL 35FC             
  705C  cdd718         CALL 18D7             ; _dec_ptr_ahl
  705F  cdd718         CALL 18D7             ; _dec_ptr_ahl
  7062  cd8018         CALL 1880             ; _load_ram_ahl
  7065  362c           LD (HL),2C            
  7067  c9             RET                   

L02_7068:      ; INFLC au graphe : solveur sur der2(expression,x,x), ou nDer(nDer(...)) en mode dxNDer ; vient de 00:35A8
  7068  210800         LD HL,0008            
  706B  fdcb0846       BIT 0,(IY+8)          
  706F  2803           JR Z,7074             
  7071  211100         LD HL,0011            
L02_7074:      ; vient de 02:706F
  7074  e5             PUSH HL               
  7075  f5             PUSH AF               
  7076  cd1a24         CALL 241A             
  7079  d7             RST 10                
  707A  ed53ecc9       LD (C9EC),DE          
  707E  78             LD A,B                
  707F  32ebc9         LD (C9EB),A           
  7082  cde218         CALL 18E2             ; _inc_ptr_bde
  7085  cde218         CALL 18E2             ; _inc_ptr_bde
  7088  cde218         CALL 18E2             ; _inc_ptr_bde
  708B  f1             POP AF                
  708C  f5             PUSH AF               
  708D  78             LD A,B                
  708E  206b           JR NZ,70FB            
  7090  210200         LD HL,0002            
  7093  cd481d         CALL 1D48             
  7096  eb             EX DE,HL              
  7097  0e2b           LD C,2B               
L02_7099:      ; vient de 02:710E
  7099  cd9c35         CALL 359C             ; _writeb_inc_ahl
  709C  f5             PUSH AF               
  709D  e5             PUSH HL               
  709E  cd8018         CALL 1880             ; _load_ram_ahl
  70A1  3610           LD (HL),10            
  70A3  3aebc9         LD A,(C9EB)           
  70A6  2aecc9         LD HL,(C9EC)          
  70A9  cd943d         CALL 3D94             
  70AC  4b             LD C,E                
  70AD  42             LD B,D                
  70AE  e1             POP HL                
  70AF  f1             POP AF                
  70B0  09             ADD HL,BC             
  70B1  ce00           ADC A,00              
  70B3  eb             EX DE,HL              
  70B4  6f             LD L,A                
  70B5  f1             POP AF                
  70B6  7d             LD A,L                
  70B7  c5             PUSH BC               
  70B8  2056           JR NZ,7110            
  70BA  210600         LD HL,0006            
  70BD  cd481d         CALL 1D48             
  70C0  010600         LD BC,0006            
L02_70C3:      ; vient de 02:7119
  70C3  eb             EX DE,HL              
  70C4  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  70C7  af             XOR A                 
  70C8  218919         LD HL,1989            
  70CB  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  70CE  ed4399c3       LD (C399),BC          
  70D2  3298c3         LD (C398),A           ; _MM_NUM_BYTES
  70D5  cd643d         CALL 3D64             ; _mm_ldir
  70D8  c1             POP BC                
  70D9  e1             POP HL                
  70DA  09             ADD HL,BC             
  70DB  eb             EX DE,HL              
  70DC  3aebc9         LD A,(C9EB)           
  70DF  2aecc9         LD HL,(C9EC)          
  70E2  cd523d         CALL 3D52             
  70E5  cd4f22         CALL 224F             
  70E8  cd4f22         CALL 224F             
  70EB  cdbf16         CALL 16BF             
  70EE  cd4f22         CALL 224F             
  70F1  cda235         CALL 35A2             
  70F4  cddb21         CALL 21DB             
  70F7  cdd716         CALL 16D7             
  70FA  c9             RET                   

L02_70FB:      ; vient de 02:708E
  70FB  210400         LD HL,0004            
  70FE  cd481d         CALL 1D48             
  7101  eb             EX DE,HL              
  7102  0e2c           LD C,2C               
  7104  cd9c35         CALL 359C             ; _writeb_inc_ahl
  7107  0e10           LD C,10               
  7109  cd9c35         CALL 359C             ; _writeb_inc_ahl
  710C  0e2c           LD C,2C               
  710E  1889           JR 7099               

L02_7110:      ; vient de 02:70B8
  7110  210d00         LD HL,000D            
  7113  cd481d         CALL 1D48             
  7116  010d00         LD BC,000D            
  7119  18a8           JR 70C3               

L02_711B:      ; dy/dx au point courant : der1, ou nDer en mode dxNDer ; vient de 00:35AE
  711B  cd4f22         CALL 224F             
  711E  cdbf16         CALL 16BF             
  7121  180e           JR 7131               

L02_7123:      ; dr/dθ au point courant : der1, ou nDer en mode dxNDer ; vient de 00:35B4, 02:7145
  7123  cd4f22         CALL 224F             
  7126  cdb416         CALL 16B4             
  7129  1806           JR 7131               

L02_712B:      ; dy/dt ou dx/dt au point courant : der1, ou nDer en mode dxNDer ; vient de 00:35BA, 02:7192, 02:719E
  712B  cd4f22         CALL 224F             
  712E  cdcb16         CALL 16CB             
L02_7131:      ; vient de 02:7121, 02:7129
  7131  3e2a           LD A,2A               
  7133  fdcb0846       BIT 0,(IY+8)          
  7137  2802           JR Z,713B             
  7139  3e2c           LD A,2C               
L02_713B:      ; vient de 02:7137
  713B  cd214d         CALL 4D21             
  713E  cdd10f         CALL 0FD1             
  7141  c29c0e         JP NZ,0E9C            
  7144  c9             RET                   

L02_7145:      ; dy/dx en mode polaire : à partir de dr/dθ, de r et de θ ; vient de 00:35C0
  7145  cd2371         CALL 7123             
  7148  cdad46         CALL 46AD             
  714B  cd4f22         CALL 224F             
  714E  cdb416         CALL 16B4             
  7151  cd2639         CALL 3926             
  7154  cd6a37         CALL 376A             ; _SIN
  7157  cd0611         CALL 1106             ; _OP2TOOP6
  715A  cd1611         CALL 1116             ; _OP1TOOP5
  715D  cd4f23         CALL 234F             
  7160  ef             RST 28                
  7161  cd7e10         CALL 107E             ; _OP1TOOP4
  7164  cdda10         CALL 10DA             ; _OP6TOOP1
  7167  ef             RST 28                
  7168  cda023         CALL 23A0             
  716B  cdba16         CALL 16BA             
  716E  cd2639         CALL 3926             
  7171  cf             RST 08                
  7172  cdda10         CALL 10DA             ; _OP6TOOP1
  7175  ef             RST 28                
  7176  cd0e11         CALL 110E             ; _OP1TOOP6
  7179  cde410         CALL 10E4             ; _OP5TOOP1
  717C  ef             RST 28                
  717D  cdd621         CALL 21D6             
  7180  cd5c17         CALL 175C             
  7183  cd1611         CALL 1116             ; _OP1TOOP5
  7186  cddf10         CALL 10DF             ; _OP4TOOP1
  7189  cdd210         CALL 10D2             ; _OP6TOOP2
  718C  cdc23f         CALL 3FC2             ; _FPADD
  718F  c3b210         JP 10B2               ; _OP5TOOP2

L02_7192:      ; dy/dx en mode paramétrique : quotient de dy/dt par dx/dt ; vient de 00:35C6
  7192  cd2b71         CALL 712B             
  7195  cd4f23         CALL 234F             
  7198  cda023         CALL 23A0             
  719B  cd1e11         CALL 111E             ; _OP2TOOP1
  719E  cd2b71         CALL 712B             
  71A1  cdd621         CALL 21D6             
  71A4  cda439         CALL 39A4             ; _FPDIV
  71A7  c9             RET                   

L02_71A8:      ; vient de 00:354E, 02:74DB, 02:74E9
  71A8  0e01           LD C,01               
L02_71AA:      ; 6 références
  71AA  f5             PUSH AF               
  71AB  78             LD A,B                
  71AC  b7             OR A                  
  71AD  2005           JR NZ,71B4            
L02_71AF:      ; vient de 02:71B6
  71AF  3e78           LD A,78               
  71B1  c3130f         JP 0F13               

L02_71B4:      ; vient de 02:71AD
  71B4  79             LD A,C                
  71B5  b7             OR A                  
  71B6  28f7           JR Z,71AF             
  71B8  f1             POP AF                
  71B9  eb             EX DE,HL              
  71BA  cd943d         CALL 3D94             
  71BD  f5             PUSH AF               
  71BE  e5             PUSH HL               
  71BF  cd211c         CALL 1C21             ; _GETB_AHL
  71C2  e601           AND 01                
  71C4  f5             PUSH AF               
  71C5  af             XOR A                 
  71C6  67             LD H,A                
  71C7  6b             LD L,E                
  71C8  1804           JR 71CE               

L02_71CA:      ; vient de 02:71CE
  71CA  85             ADD A,L               
  71CB  3001           JR NC,71CE            
  71CD  24             INC H                 
L02_71CE:      ; vient de 02:71C8, 02:71CB
  71CE  10fa           DJNZ 71CA             
  71D0  0d             DEC C                 
  71D1  81             ADD A,C               
  71D2  3001           JR NC,71D5            
  71D4  24             INC H                 
L02_71D5:      ; vient de 02:71D2
  71D5  6f             LD L,A                
  71D6  cdbd0f         CALL 0FBD             
  71D9  c1             POP BC                
  71DA  cb40           BIT 0,B               
  71DC  2801           JR Z,71DF             
  71DE  29             ADD HL,HL             
L02_71DF:      ; vient de 02:71DC
  71DF  d1             POP DE                
  71E0  f1             POP AF                
  71E1  19             ADD HL,DE             
  71E2  ce00           ADC A,00              
  71E4  c9             RET                   

  71E5  db EDh,4Bh,C8h,C0h

L02_71E9:      ; vient de 00:355A, 02:7557, 02:7564, 02:756E
  71E9  cdd436         CALL 36D4             
  71EC  1810           JR 71FE               

L02_71EE:      ; vient de 02:72AF, 02:7B20
  71EE  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
  71F2  cdec36         CALL 36EC             
  71F5  1807           JR 71FE               

L02_71F7:      ; 17 références
  71F7  ed4bc0c0       LD BC,(C0C0)          ; _OP6
L02_71FB:      ; 13 références
  71FB  cdf836         CALL 36F8             
L02_71FE:      ; vient de 02:71EC, 02:71F5, 02:7298, 02:7C8E
  71FE  eb             EX DE,HL              
L02_71FF:      ; vient de 00:36F2, 02:50A1
  71FF  cdaa71         CALL 71AA             
  7202  1189c0         LD DE,C089            ; adresse de _OP1
L02_7205:      ; vient de 02:7237
  7205  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7208  ed5396c3       LD (C396),DE          
  720C  af             XOR A                 
  720D  3295c3         LD (C395),A           ; _ABS_DEST_ADDR
  7210  c5             PUSH BC               
  7211  cd0e36         CALL 360E             ; _ABS_MOV10B
  7214  c1             POP BC                
  7215  cb40           BIT 0,B               
  7217  c8             RET Z                 
  7218  2a96c3         LD HL,(C396)          
  721B  23             INC HL                
  721C  2296c3         LD (C396),HL          
  721F  cd0e36         CALL 360E             ; _ABS_MOV10B
  7222  c9             RET                   

L02_7223:      ; vient de 00:3560
  7223  cdf836         CALL 36F8             
  7226  eb             EX DE,HL              
  7227  1808           JR 7231               

L02_7229:      ; vient de 02:7345
  7229  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
L02_722D:      ; vient de 02:5064, 02:72CB
  722D  cdec36         CALL 36EC             
  7230  eb             EX DE,HL              
L02_7231:      ; vient de 00:3566, 02:7227, 02:7699, 02:77BD
  7231  cdaa71         CALL 71AA             
  7234  1194c0         LD DE,C094            ; adresse de _OP2
  7237  18cc           JR 7205               

L02_7239:      ; vient de 02:76E2, 02:778E, 02:77C3, 02:78F8, 02:7925
  7239  ed4bc0c0       LD BC,(C0C0)          ; _OP6
L02_723D:      ; vient de 00:356C, 02:796F, 02:7C72, 02:7CAD, 02:7D35
  723D  cdf836         CALL 36F8             
  7240  1812           JR 7254               

L02_7242:      ; utilisée seulement par du calcul de aug ; vient de 02:7B23, 02:7B3F
  7242  cdf616         CALL 16F6             
  7245  2806           JR Z,724D             
  7247  cdc90f         CALL 0FC9             
  724A  c4ee0f         CALL NZ,0FEE          
L02_724D:      ; vient de 00:3572, 02:7245, 02:7309
  724D  ed4bc8c0       LD BC,(C0C8)          ; _OP6+8
L02_7251:      ; 8 références
  7251  cdd436         CALL 36D4             
L02_7254:      ; vient de 02:7240
  7254  eb             EX DE,HL              
L02_7255:      ; vient de 00:3578
  7255  cdaa71         CALL 71AA             
  7258  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  725B  cd1216         CALL 1612             
  725E  cd1436         CALL 3614             ; _ABS_MOVFROP1
  7261  3a89c0         LD A,(C089)           ; _OP1
  7264  e601           AND 01                
  7266  c8             RET Z                 
  7267  2a93c3         LD HL,(C393)          
  726A  23             INC HL                
  726B  2293c3         LD (C393),HL          
  726E  cd0e36         CALL 360E             ; _ABS_MOV10B
  7271  c9             RET                   

L02_7272:      ; 7 références
  7272  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7276  cd5172         CALL 7251             
L02_7279:      ; vient de 02:506C, 02:50AC, 02:73DB, 02:741D
  7279  21c0c0         LD HL,C0C0            ; adresse de _OP6
  727C  35             DEC (HL)              
  727D  c0             RET NZ                
  727E  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7281  77             LD (HL),A             
  7282  23             INC HL                
  7283  35             DEC (HL)              
  7284  c9             RET                   

L02_7285:      ; vient de 02:73D6
  7285  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  7288  35             DEC (HL)              
  7289  c0             RET NZ                
  728A  3ac9c0         LD A,(C0C9)           ; _OP6+9
  728D  77             LD (HL),A             
  728E  2b             DEC HL                
  728F  35             DEC (HL)              
  7290  c9             RET                   

L02_7291:      ; vient de 02:79B9
  7291  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7295  cdf836         CALL 36F8             
L02_7298:      ; vient de 02:7448
  7298  cdfe71         CALL 71FE             
  729B  cdf616         CALL 16F6             
  729E  c8             RET Z                 
L02_729F:      ; vient de 02:72A9, 02:72B2, 02:79EF
  729F  cdc90f         CALL 0FC9             
  72A2  c41c12         CALL NZ,121C          ; _OP2SET0
  72A5  c9             RET                   

L02_72A6:      ; vient de 02:72BF, 02:7325
  72A6  cdf771         CALL 71F7             
  72A9  cd9f72         CALL 729F             
  72AC  cd9c22         CALL 229C             
  72AF  cdee71         CALL 71EE             
  72B2  18eb           JR 729F               

L02_72B4:      ; utilisée seulement par du calcul de + ; vient de 02:53DE
  72B4  3e01           LD A,01               
  72B6  1801           JR 72B9               

L02_72B8:      ; vient de 02:53DA
  72B8  af             XOR A                 
L02_72B9:      ; vient de 02:72B6
  72B9  f5             PUSH AF               
L02_72BA:      ; vient de 02:72DC
  72BA  cdf616         CALL 16F6             
  72BD  2805           JR Z,72C4             
  72BF  cda672         CALL 72A6             
  72C2  180a           JR 72CE               

L02_72C4:      ; vient de 02:72BD
  72C4  cdf771         CALL 71F7             
  72C7  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  72CB  cd2d72         CALL 722D             
L02_72CE:      ; vient de 02:72C2
  72CE  f1             POP AF                
  72CF  f5             PUSH AF               
  72D0  cd5573         CALL 7355             
  72D3  cd7272         CALL 7272             
  72D6  2ac0c0         LD HL,(C0C0)          ; _OP6
  72D9  22c4c0         LD (C0C4),HL          ; _OP6+4
  72DC  20dc           JR NZ,72BA            
  72DE  f1             POP AF                
  72DF  c9             RET                   

L02_72E0:      ; vient de 02:54C0, 02:5A76, 02:7DAB, 02:7EB2
  72E0  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  72E3  e5             PUSH HL               
  72E4  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
  72E8  c5             PUSH BC               
L02_72E9:      ; vient de 02:7310, 02:7317
  72E9  cd7473         CALL 7374             
L02_72EC:      ; vient de 02:72FC
  72EC  af             XOR A                 
  72ED  cd1c73         CALL 731C             
  72F0  c1             POP BC                
  72F1  c5             PUSH BC               
  72F2  21c0c0         LD HL,C0C0            ; adresse de _OP6
  72F5  35             DEC (HL)              
  72F6  e5             PUSH HL               
  72F7  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  72FA  35             DEC (HL)              
  72FB  d1             POP DE                
  72FC  20ee           JR NZ,72EC            
  72FE  70             LD (HL),B             
  72FF  2b             DEC HL                
  7300  35             DEC (HL)              
  7301  eb             EX DE,HL              
  7302  70             LD (HL),B             
  7303  2004           JR NZ,7309            
  7305  23             INC HL                
  7306  35             DEC (HL)              
  7307  eb             EX DE,HL              
  7308  71             LD (HL),C             
L02_7309:      ; vient de 02:7303
  7309  cd4d72         CALL 724D             
  730C  21c8c0         LD HL,C0C8            ; adresse de _OP6+8
  730F  35             DEC (HL)              
  7310  20d7           JR NZ,72E9            
  7312  c1             POP BC                
  7313  c5             PUSH BC               
  7314  71             LD (HL),C             
  7315  23             INC HL                
  7316  35             DEC (HL)              
  7317  20d0           JR NZ,72E9            
  7319  c1             POP BC                
  731A  c1             POP BC                
  731B  c9             RET                   

L02_731C:      ; vient de 02:72ED, 02:741A
  731C  cdf616         CALL 16F6             
  731F  281e           JR Z,733F             
  7321  f5             PUSH AF               
  7322  cd9c22         CALL 229C             
  7325  cda672         CALL 72A6             
  7328  f1             POP AF                
  7329  300e           JR NC,7339            
  732B  cd4a23         CALL 234A             
  732E  3a9fc0         LD A,(C09F)           ; _OP3
  7331  ee80           XOR 80                
  7333  329fc0         LD (C09F),A           ; _OP3
  7336  cd9123         CALL 2391             
L02_7339:      ; vient de 02:7329, 02:7690
  7339  cd1540         CALL 4015             
L02_733C:      ; vient de 02:7353
  733C  c30340         JP 4003               

L02_733F:      ; vient de 02:731F
  733F  cd1611         CALL 1116             ; _OP1TOOP5
  7342  cdf771         CALL 71F7             
  7345  cd2972         CALL 7229             
  7348  ef             RST 28                
  7349  cdb210         CALL 10B2             ; _OP5TOOP2
L02_734C:      ; vient de 02:7351
  734C  f7             RST 30                
  734D  c9             RET                   

L02_734E:      ; vient de 02:7355
  734E  cdf616         CALL 16F6             
  7351  28f9           JR Z,734C             
  7353  18e7           JR 733C               

L02_7355:      ; utilisée seulement par du calcul de + ; vient de 02:72D0
  7355  28f7           JR Z,734E             
  7357  cdf616         CALL 16F6             
  735A  ca5279         JP Z,7952             
  735D  c30040         JP 4000               

L02_7360:      ; utilisée seulement par du calcul de unitV ; vient de 02:79C4
  7360  300a           JR NC,736C            
  7362  cdf616         CALL 16F6             
  7365  c24d40         JP NZ,404D            
  7368  cda439         CALL 39A4             ; _FPDIV
  736B  c9             RET                   

L02_736C:      ; vient de 02:7360, 02:7492
  736C  cdf616         CALL 16F6             
  736F  c21540         JP NZ,4015            
  7372  ef             RST 28                
  7373  c9             RET                   

L02_7374:      ; 9 références
  7374  cdf616         CALL 16F6             
  7377  ca2112         JP Z,1221             ; _OP1SET0
  737A  c3eb0f         JP 0FEB               

  737D  af             XOR A                 
  737E  d601           SUB 01                
  7380  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7383  32c9c0         LD (C0C9),A           ; _OP6+9
  7386  f5             PUSH AF               
  7387  180d           JR 7396               

L02_7389:      ; vient de 02:76AF, 02:76FC, 02:7C16, 02:7C28
  7389  3e01           LD A,01               
  738B  1801           JR 738E               

L02_738D:      ; vient de 02:5CA0, 02:798B, 02:7A94
  738D  af             XOR A                 
L02_738E:      ; vient de 02:738B
  738E  b7             OR A                  
  738F  f5             PUSH AF               
  7390  3ac0c0         LD A,(C0C0)           ; _OP6
  7393  32c8c0         LD (C0C8),A           ; _OP6+8
L02_7396:      ; vient de 02:7387
  7396  cd2112         CALL 1221             ; _OP1SET0
  7399  f1             POP AF                
  739A  f5             PUSH AF               
  739B  c44f22         CALL NZ,224F          
L02_739E:      ; vient de 02:73DE
  739E  cd1611         CALL 1116             ; _OP1TOOP5
  73A1  cdcc7e         CALL 7ECC             
  73A4  f1             POP AF                
  73A5  f5             PUSH AF               
  73A6  cc9839         CALL Z,3998           ; _FPSQUARE
  73A9  cdb210         CALL 10B2             ; _OP5TOOP2
  73AC  cdea15         CALL 15EA             
  73AF  cde515         CALL 15E5             
  73B2  f7             RST 30                
  73B3  f1             POP AF                
  73B4  f5             PUSH AF               
  73B5  281b           JR Z,73D2             
  73B7  3ac0c0         LD A,(C0C0)           ; _OP6
  73BA  3003           JR NC,73BF            
  73BC  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
L02_73BF:      ; vient de 02:73BA
  73BF  fe01           CP 01                 
  73C1  200f           JR NZ,73D2            
  73C3  cd4f23         CALL 234F             
  73C6  cdaa10         CALL 10AA             ; _OP1TOOP3
  73C9  cd1910         CALL 1019             
  73CC  d49123         CALL NC,2391          
  73CF  cd2112         CALL 1221             ; _OP1SET0
L02_73D2:      ; vient de 02:73B5, 02:73C1
  73D2  f1             POP AF                
  73D3  f5             PUSH AF               
  73D4  3005           JR NC,73DB            
  73D6  cd8572         CALL 7285             
  73D9  1803           JR 73DE               

L02_73DB:      ; vient de 02:73D4
  73DB  cd7972         CALL 7279             
L02_73DE:      ; vient de 02:73D9
  73DE  20be           JR NZ,739E            
  73E0  f1             POP AF                
  73E1  c2db21         JP NZ,21DB            
  73E4  cd9239         CALL 3992             ; _SQROOT
  73E7  c9             RET                   

L02_73E8:      ; remplit une matrice n × n avec l'identité (ident, eigVc) ; vient de 00:37B2, 02:5BB5, 02:6374, 02:7E2A
  73E8  ed4bc8c0       LD BC,(C0C8)          ; _OP6+8
  73EC  ed43c0c0       LD (C0C0),BC          ; _OP6
  73F0  cdc711         CALL 11C7             ; _op1set1
  73F3  cdf616         CALL 16F6             
  73F6  c4ee0f         CALL NZ,0FEE          
L02_73F9:      ; vient de 02:635A, 02:740A, 02:740E
  73F9  cd7272         CALL 7272             
  73FC  c8             RET Z                 
  73FD  218cc0         LD HL,C08C            ; adresse de _OP1M
  7400  3600           LD (HL),00            
  7402  3ac0c0         LD A,(C0C0)           ; _OP6
  7405  47             LD B,A                
  7406  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7409  b8             CP B                  
  740A  20ed           JR NZ,73F9            
  740C  3610           LD (HL),10            
  740E  18e9           JR 73F9               

L02_7410:      ; utilisée seulement par du calcul de dot ; vient de 02:520F
  7410  3ac0c0         LD A,(C0C0)           ; _OP6
  7413  32c8c0         LD (C0C8),A           ; _OP6+8
  7416  cd7473         CALL 7374             
L02_7419:      ; vient de 02:7429
  7419  37             SCF                   
  741A  cd1c73         CALL 731C             
  741D  cd7972         CALL 7279             
  7420  c8             RET Z                 
  7421  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7425  ed43c4c0       LD (C0C4),BC          ; _OP6+4
  7429  18ee           JR 7419               

L02_742B:      ; vient de 02:748F
  742B  3ac5c0         LD A,(C0C5)           ; _OP6+5
  742E  57             LD D,A                
  742F  cdec36         CALL 36EC             
  7432  1807           JR 743B               

L02_7434:      ; vient de 02:7485
  7434  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7437  57             LD D,A                
  7438  cdf836         CALL 36F8             
L02_743B:      ; vient de 02:7432
  743B  5f             LD E,A                
  743C  7a             LD A,D                
  743D  b8             CP B                  
  743E  3005           JR NC,7445            
  7440  cd7473         CALL 7374             
  7443  1806           JR 744B               

L02_7445:      ; vient de 02:743E
  7445  7b             LD A,E                
  7446  0e01           LD C,01               
  7448  cd9872         CALL 7298             
L02_744B:      ; vient de 02:7443
  744B  c3f616         JP 16F6               

L02_744E:      ; utilisée seulement par du calcul de cross ; vient de 02:51EF
  744E  010302         LD BC,0203            
  7451  cd6c74         CALL 746C             
  7454  cde87a         CALL 7AE8             
  7457  010103         LD BC,0301            
  745A  cd6c74         CALL 746C             
  745D  cdb17a         CALL 7AB1             
  7460  010201         LD BC,0102            
  7463  cd6c74         CALL 746C             
L02_7466:      ; vient de 02:7A69, 02:7A91, 02:7A9C, 02:7AC7
  7466  010103         LD BC,0301            
  7469  c35172         JP 7251               

L02_746C:      ; utilisée seulement par du calcul de cross ; vient de 02:7451, 02:745A, 02:7463
  746C  cd8474         CALL 7484             
  746F  c5             PUSH BC               
  7470  df             RST 18                
  7471  d1             POP DE                
  7472  43             LD B,E                
  7473  4a             LD C,D                
  7474  cd8474         CALL 7484             
  7477  cdf616         CALL 16F6             
  747A  c20040         JP NZ,4000            
  747D  cdd621         CALL 21D6             
  7480  cd5c17         CALL 175C             
  7483  c9             RET                   

L02_7484:      ; utilisée seulement par du calcul de cross ; vient de 02:746C, 02:7474
  7484  c5             PUSH BC               
  7485  cd3474         CALL 7434             
  7488  c49c22         CALL NZ,229C          
  748B  cf             RST 08                
  748C  c1             POP BC                
  748D  c5             PUSH BC               
  748E  41             LD B,C                
  748F  cd2b74         CALL 742B             
  7492  cd6c73         CALL 736C             
  7495  c1             POP BC                
  7496  c9             RET                   

L02_7497:      ; utilisée seulement par du calcul de ᵀ ; vient de 02:5BCE
  7497  2ac0c0         LD HL,(C0C0)          ; _OP6
  749A  e5             PUSH HL               
L02_749B:      ; vient de 02:74B0, 02:74B7
  749B  cdf771         CALL 71F7             
  749E  cdc90f         CALL 0FC9             
  74A1  cc3645         CALL Z,4536           
  74A4  2ac0c0         LD HL,(C0C0)          ; _OP6
  74A7  45             LD B,L                
  74A8  4c             LD C,H                
  74A9  cd5172         CALL 7251             
  74AC  21c0c0         LD HL,C0C0            ; adresse de _OP6
  74AF  35             DEC (HL)              
  74B0  20e9           JR NZ,749B            
  74B2  c1             POP BC                
  74B3  c5             PUSH BC               
  74B4  71             LD (HL),C             
  74B5  23             INC HL                
  74B6  35             DEC (HL)              
  74B7  20e2           JR NZ,749B            
  74B9  e1             POP HL                
  74BA  45             LD B,L                
  74BB  4c             LD C,H                
  74BC  c9             RET                   

L02_74BD:      ; utilisée seulement par du calcul de rSwap ; vient de 02:62C0
  74BD  cdd436         CALL 36D4             
L02_74C0:      ; vient de 02:788E
  74C0  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  74C3  cd211c         CALL 1C21             ; _GETB_AHL
  74C6  6f             LD L,A                
  74C7  2600           LD H,00               
  74C9  cdbd0f         CALL 0FBD             
  74CC  cdf616         CALL 16F6             
  74CF  2801           JR Z,74D2             
  74D1  29             ADD HL,HL             
L02_74D2:      ; vient de 02:74CF
  74D2  e5             PUSH HL               
  74D3  3ac4c0         LD A,(C0C4)           ; _OP6+4
  74D6  47             LD B,A                
  74D7  cdfc35         CALL 35FC             
  74DA  eb             EX DE,HL              
  74DB  cda871         CALL 71A8             
  74DE  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  74E1  3ac5c0         LD A,(C0C5)           ; _OP6+5
  74E4  47             LD B,A                
  74E5  cdfc35         CALL 35FC             
  74E8  eb             EX DE,HL              
  74E9  cda871         CALL 71A8             
  74EC  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  74EF  c1             POP BC                
L02_74F0:      ; vient de 02:75ED
  74F0  c5             PUSH BC               
  74F1  cd4f22         CALL 224F             
  74F4  e1             POP HL                
L02_74F5:      ; vient de 02:752A
  74F5  e5             PUSH HL               
  74F6  cdfc35         CALL 35FC             
  74F9  f5             PUSH AF               
  74FA  e5             PUSH HL               
  74FB  cd1235         CALL 3512             
  74FE  f5             PUSH AF               
  74FF  e5             PUSH HL               
  7500  cd8438         CALL 3884             ; _ABS_MOV10TOOP1_noset
  7503  e1             POP HL                
  7504  f1             POP AF                
  7505  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7508  e1             POP HL                
  7509  f1             POP AF                
  750A  f5             PUSH AF               
  750B  e5             PUSH HL               
  750C  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  750F  cd0e36         CALL 360E             ; _ABS_MOV10B
  7512  cdfc35         CALL 35FC             
  7515  d1             POP DE                
  7516  c1             POP BC                
  7517  f5             PUSH AF               
  7518  e5             PUSH HL               
  7519  eb             EX DE,HL              
  751A  78             LD A,B                
  751B  cd1835         CALL 3518             ; _ABS_MOVFROP1_SET_D
  751E  e1             POP HL                
  751F  f1             POP AF                
  7520  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7523  e1             POP HL                
  7524  110a00         LD DE,000A            
  7527  b7             OR A                  
  7528  ed52           SBC HL,DE             
  752A  20c9           JR NZ,74F5            
  752C  c3db21         JP 21DB               

L02_752F:      ; utilisée seulement par du calcul de rAdd ; vient de 02:62B6
  752F  af             XOR A                 
  7530  1805           JR 7537               

L02_7532:      ; utilisée seulement par du calcul de mRAdd ; vient de 02:63F1
  7532  3e01           LD A,01               
L02_7534:      ; vient de 02:758A
  7534  f5             PUSH AF               
  7535  df             RST 18                
  7536  f1             POP AF                
L02_7537:      ; vient de 02:7530
  7537  32c0c0         LD (C0C0),A           ; _OP6
  753A  3ac8c0         LD A,(C0C8)           ; _OP6+8
  753D  32c6c0         LD (C0C6),A           ; _OP6+6
L02_7540:      ; vient de 02:757E
  7540  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
  7543  46             LD B,(HL)             
  7544  23             INC HL                
  7545  23             INC HL                
  7546  4e             LD C,(HL)             
  7547  c5             PUSH BC               
  7548  3ac0c0         LD A,(C0C0)           ; _OP6
  754B  d601           SUB 01                
  754D  3815           JR C,7564             
  754F  f5             PUSH AF               
  7550  c5             PUSH BC               
  7551  cdb621         CALL 21B6             
  7554  df             RST 18                
  7555  df             RST 18                
  7556  c1             POP BC                
  7557  cde971         CALL 71E9             
  755A  3e70           LD A,70               
  755C  cd294d         CALL 4D29             
  755F  f1             POP AF                
  7560  2014           JR NZ,7576            
  7562  1803           JR 7567               

L02_7564:      ; vient de 02:754D
  7564  cde971         CALL 71E9             
L02_7567:      ; vient de 02:7562
  7567  df             RST 18                
  7568  c1             POP BC                
  7569  3ac5c0         LD A,(C0C5)           ; _OP6+5
  756C  47             LD B,A                
  756D  c5             PUSH BC               
  756E  cde971         CALL 71E9             
  7571  3e60           LD A,60               
  7573  cd294d         CALL 4D29             
L02_7576:      ; vient de 02:7560
  7576  c1             POP BC                
  7577  cd5172         CALL 7251             
  757A  21c6c0         LD HL,C0C6            ; adresse de _OP6+6
  757D  35             DEC (HL)              
  757E  20c0           JR NZ,7540            
  7580  3ac0c0         LD A,(C0C0)           ; _OP6
  7583  b7             OR A                  
  7584  c8             RET Z                 
  7585  c3a621         JP 21A6               

L02_7588:      ; utilisée seulement par du calcul de multR ; vient de 02:62CD
  7588  3e02           LD A,02               
  758A  18a8           JR 7534               

L02_758C:      ; vient de 02:75F6, 02:793A
  758C  c5             PUSH BC               
  758D  cdec36         CALL 36EC             
  7590  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7593  48             LD C,B                
  7594  0600           LD B,00               
  7596  09             ADD HL,BC             
  7597  ce00           ADC A,00              
  7599  41             LD B,C                
L02_759A:      ; vient de 02:75A7
  759A  f5             PUSH AF               
  759B  e5             PUSH HL               
  759C  cd211c         CALL 1C21             ; _GETB_AHL
  759F  b8             CP B                  
  75A0  2009           JR NZ,75AB            
  75A2  e1             POP HL                
  75A3  f1             POP AF                
  75A4  cdd718         CALL 18D7             ; _dec_ptr_ahl
  75A7  10f1           DJNZ 759A             
  75A9  c1             POP BC                
  75AA  c9             RET                   

L02_75AB:      ; vient de 02:75A0
  75AB  48             LD C,B                
L02_75AC:      ; vient de 02:75B9
  75AC  e1             POP HL                
  75AD  f1             POP AF                
  75AE  cdd718         CALL 18D7             ; _dec_ptr_ahl
  75B1  f5             PUSH AF               
  75B2  e5             PUSH HL               
  75B3  05             DEC B                 
  75B4  cd8018         CALL 1880             ; _load_ram_ahl
  75B7  79             LD A,C                
  75B8  be             CP (HL)               
  75B9  20f1           JR NZ,75AC            
  75BB  e1             POP HL                
  75BC  f1             POP AF                
  75BD  c5             PUSH BC               
  75BE  78             LD A,B                
  75BF  cdf875         CALL 75F8             
  75C2  c1             POP BC                
  75C3  f1             POP AF                
  75C4  f5             PUSH AF               
L02_75C5:      ; vient de 02:75F3
  75C5  f5             PUSH AF               
  75C6  c5             PUSH BC               
  75C7  47             LD B,A                
  75C8  cdf836         CALL 36F8             
  75CB  eb             EX DE,HL              
  75CC  cdaa71         CALL 71AA             
  75CF  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  75D2  c1             POP BC                
  75D3  f1             POP AF                
  75D4  f5             PUSH AF               
  75D5  c5             PUSH BC               
  75D6  48             LD C,B                
  75D7  47             LD B,A                
  75D8  cdf836         CALL 36F8             
  75DB  eb             EX DE,HL              
  75DC  cdaa71         CALL 71AA             
  75DF  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  75E2  0e0a           LD C,0A               
  75E4  cdf616         CALL 16F6             
  75E7  2802           JR Z,75EB             
  75E9  0e14           LD C,14               
L02_75EB:      ; vient de 02:75E7
  75EB  0600           LD B,00               
  75ED  cdf074         CALL 74F0             
  75F0  c1             POP BC                
  75F1  f1             POP AF                
  75F2  3d             DEC A                 
  75F3  20d0           JR NZ,75C5            
  75F5  c1             POP BC                
  75F6  1894           JR 758C               

L02_75F8:      ; vient de 02:75BF, 02:7878
  75F8  1600           LD D,00               
  75FA  5f             LD E,A                
  75FB  cdec36         CALL 36EC             
  75FE  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7601  19             ADD HL,DE             
  7602  ce00           ADC A,00              
  7604  f5             PUSH AF               
  7605  e5             PUSH HL               
  7606  ed52           SBC HL,DE             
  7608  de00           SBC A,00              
  760A  59             LD E,C                
  760B  19             ADD HL,DE             
  760C  ce00           ADC A,00              
  760E  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7611  cd211c         CALL 1C21             ; _GETB_AHL
  7614  47             LD B,A                
  7615  e1             POP HL                
  7616  f1             POP AF                
  7617  cd211c         CALL 1C21             ; _GETB_AHL
  761A  70             LD (HL),B             
  761B  47             LD B,A                
  761C  cd1235         CALL 3512             
  761F  cd8018         CALL 1880             ; _load_ram_ahl
  7622  70             LD (HL),B             
  7623  c9             RET                   

L02_7624:      ; vient de 02:7815, 02:7C5C
  7624  f5             PUSH AF               
  7625  c5             PUSH BC               
  7626  cdcc7e         CALL 7ECC             
  7629  cd4f22         CALL 224F             
L02_762C:      ; vient de 02:7646, 02:7648, 02:765E
  762C  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  762F  c1             POP BC                
  7630  b9             CP C                  
  7631  2005           JR NZ,7638            
  7633  cdd121         CALL 21D1             
  7636  f1             POP AF                
  7637  c9             RET                   

L02_7638:      ; vient de 02:7631
  7638  c5             PUSH BC               
  7639  3c             INC A                 
  763A  32c1c0         LD (C0C1),A           ; _OP6EXPM
  763D  cdcc7e         CALL 7ECC             
  7640  cd4f23         CALL 234F             
  7643  cd1910         CALL 1019             
  7646  38e4           JR C,762C             
  7648  28e2           JR Z,762C             
  764A  cdcc7e         CALL 7ECC             
  764D  cda023         CALL 23A0             
  7650  c1             POP BC                
  7651  f1             POP AF                
  7652  ee01           XOR 01                
  7654  f5             PUSH AF               
  7655  c5             PUSH BC               
  7656  48             LD C,B                
  7657  47             LD B,A                
  7658  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  765B  cd6e78         CALL 786E             
  765E  18cc           JR 762C               

L02_7660:      ; vient de 02:777F
  7660  3e01           LD A,01               
L02_7662:      ; vient de 02:7777
  7662  32c4c0         LD (C0C4),A           ; _OP6+4
L02_7665:      ; vient de 02:797F
  7665  cd7473         CALL 7374             
L02_7668:      ; vient de 02:78F2, 02:7922
  7668  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
L02_766B:      ; vient de 02:76A5
  766B  4e             LD C,(HL)             
  766C  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  766F  47             LD B,A                
  7670  3ac5c0         LD A,(C0C5)           ; _OP6+5
  7673  be             CP (HL)               
  7674  d8             RET C                 
  7675  c5             PUSH BC               
  7676  df             RST 18                
  7677  c1             POP BC                
  7678  cdfb71         CALL 71FB             
  767B  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  767F  3ac4c0         LD A,(C0C4)           ; _OP6+4
  7682  47             LD B,A                
  7683  cdf616         CALL 16F6             
  7686  280d           JR Z,7695             
  7688  c5             PUSH BC               
  7689  cd9c22         CALL 229C             
  768C  c1             POP BC                
  768D  cdfb71         CALL 71FB             
  7690  cd3973         CALL 7339             
  7693  180c           JR 76A1               

L02_7695:      ; vient de 02:7686
  7695  cdf836         CALL 36F8             
  7698  eb             EX DE,HL              
  7699  cd3172         CALL 7231             
  769C  ef             RST 28                
  769D  cdd621         CALL 21D6             
  76A0  f7             RST 30                
L02_76A1:      ; vient de 02:7693
  76A1  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
  76A4  34             INC (HL)              
  76A5  18c4           JR 766B               

L02_76A7:      ; utilisée seulement par du calcul de simult ; vient de 02:56E8
  76A7  2ac0c0         LD HL,(C0C0)          ; _OP6
  76AA  e5             PUSH HL               
  76AB  6c             LD L,H                
  76AC  22c0c0         LD (C0C0),HL          ; _OP6
  76AF  cd8973         CALL 7389             
  76B2  e1             POP HL                
  76B3  22c0c0         LD (C0C0),HL          ; _OP6
  76B6  22c8c0         LD (C0C8),HL          ; _OP6+8
  76B9  6c             LD L,H                
  76BA  3e08           LD A,08               
  76BC  f5             PUSH AF               
  76BD  e5             PUSH HL               
  76BE  1846           JR 7706               

L02_76C0:      ; vient de 02:59F1, 02:5A3B, 02:6365
  76C0  f5             PUSH AF               
  76C1  2ac0c0         LD HL,(C0C0)          ; _OP6
  76C4  7c             LD A,H                
  76C5  bd             CP L                  
  76C6  c2bc0e         JP NZ,0EBC            
  76C9  fe01           CP 01                 
  76CB  2018           JR NZ,76E5            
  76CD  cdf771         CALL 71F7             
  76D0  f1             POP AF                
  76D1  cb7f           BIT 7,A               
  76D3  2002           JR NZ,76D7            
  76D5  b7             OR A                  
  76D6  c0             RET NZ                
L02_76D7:      ; vient de 02:76D3
  76D7  cdf616         CALL 16F6             
  76DA  f5             PUSH AF               
  76DB  ccf839         CALL Z,39F8           ; _FPRECIP
  76DE  f1             POP AF                
  76DF  c44040         CALL NZ,4040          
  76E2  c33972         JP 7239               

L02_76E5:      ; vient de 02:76CB
  76E5  f1             POP AF                
  76E6  f5             PUSH AF               
  76E7  e5             PUSH HL               
  76E8  cb7f           BIT 7,A               
  76EA  f5             PUSH AF               
  76EB  cd2112         CALL 1221             ; _OP1SET0
  76EE  f1             POP AF                
  76EF  2807           JR Z,76F8             
  76F1  e1             POP HL                
  76F2  f1             POP AF                
  76F3  af             XOR A                 
  76F4  f5             PUSH AF               
  76F5  e5             PUSH HL               
  76F6  181e           JR 7716               

L02_76F8:      ; vient de 02:76EF
  76F8  2ac0c0         LD HL,(C0C0)          ; _OP6
  76FB  e5             PUSH HL               
  76FC  cd8973         CALL 7389             
  76FF  e1             POP HL                
  7700  22c0c0         LD (C0C0),HL          ; _OP6
  7703  22c8c0         LD (C0C8),HL          ; _OP6+8
L02_7706:      ; vient de 02:76BE
  7706  2600           LD H,00               
  7708  cdd417         CALL 17D4             
  770B  ef             RST 28                
  770C  cdbf11         CALL 11BF             ; _OP2SET3
  770F  21f3fb         LD HL,FBF3            
  7712  2295c0         LD (C095),HL          ; _OP2EXPM
  7715  ef             RST 28                
L02_7716:      ; vient de 02:76F6
  7716  cd4f22         CALL 224F             
  7719  e1             POP HL                
  771A  f1             POP AF                
  771B  e5             PUSH HL               
  771C  f5             PUSH AF               
  771D  b7             OR A                  
  771E  201a           JR NZ,773A            
  7720  4c             LD C,H                
  7721  0600           LD B,00               
  7723  cdec36         CALL 36EC             
  7726  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7729  09             ADD HL,BC             
  772A  ce00           ADC A,00              
  772C  41             LD B,C                
L02_772D:      ; vient de 02:7738
  772D  f5             PUSH AF               
  772E  e5             PUSH HL               
  772F  cd8018         CALL 1880             ; _load_ram_ahl
  7732  70             LD (HL),B             
  7733  e1             POP HL                
  7734  f1             POP AF                
  7735  cdd718         CALL 18D7             ; _dec_ptr_ahl
  7738  10f3           DJNZ 772D             
L02_773A:      ; vient de 02:771E
  773A  010000         LD BC,0000            
  773D  ed43c0c0       LD (C0C0),BC          ; _OP6
L02_7741:      ; vient de 02:77DF
  7741  f1             POP AF                
L02_7742:      ; vient de 02:77F4, 02:78D4
  7742  e1             POP HL                
  7743  e5             PUSH HL               
  7744  e66f           AND 6F                
  7746  f5             PUSH AF               
  7747  48             LD C,B                
  7748  0c             INC C                 
  7749  cb5f           BIT 3,A               
  774B  2805           JR Z,7752             
  774D  7c             LD A,H                
  774E  b9             CP C                  
  774F  da9678         JP C,7896             
L02_7752:      ; vient de 02:774B
  7752  78             LD A,B                
  7753  41             LD B,C                
  7754  32c5c0         LD (C0C5),A           ; _OP6+5
L02_7757:      ; vient de 02:779F, 02:77E3
  7757  ed43c0c0       LD (C0C0),BC          ; _OP6
  775B  f1             POP AF                
  775C  f5             PUSH AF               
  775D  cb6f           BIT 5,A               
  775F  281e           JR Z,777F             
  7761  cb7f           BIT 7,A               
  7763  2011           JR NZ,7776            
  7765  cdc711         CALL 11C7             ; _op1set1
  7768  f1             POP AF                
  7769  cbff           SET 7,A               
  776B  f5             PUSH AF               
  776C  cdf616         CALL 16F6             
  776F  2831           JR Z,77A2             
  7771  cdee0f         CALL 0FEE             
  7774  182c           JR 77A2               

L02_7776:      ; vient de 02:7763
  7776  79             LD A,C                
  7777  cd6276         CALL 7662             
  777A  cd1d7a         CALL 7A1D             
  777D  1823           JR 77A2               

L02_777F:      ; vient de 02:775F
  777F  cd6076         CALL 7660             
  7782  cd3d79         CALL 793D             
  7785  f1             POP AF                
  7786  cb67           BIT 4,A               
  7788  2017           JR NZ,77A1            
  778A  b7             OR A                  
  778B  cbff           SET 7,A               
  778D  f5             PUSH AF               
  778E  cd3972         CALL 7239             
L02_7791:      ; vient de 02:77D2
  7791  f1             POP AF                
  7792  e1             POP HL                
  7793  e5             PUSH HL               
  7794  f5             PUSH AF               
  7795  6f             LD L,A                
  7796  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  779A  7c             LD A,H                
  779B  b8             CP B                  
  779C  2848           JR Z,77E6             
  779E  04             INC B                 
  779F  18b6           JR 7757               

L02_77A1:      ; vient de 02:7788
  77A1  f5             PUSH AF               
L02_77A2:      ; vient de 02:776F, 02:7774, 02:777D
  77A2  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  77A6  48             LD C,B                
  77A7  cdf616         CALL 16F6             
  77AA  280d           JR Z,77B9             
  77AC  c5             PUSH BC               
  77AD  cd9c22         CALL 229C             
  77B0  c1             POP BC                
  77B1  cdfb71         CALL 71FB             
  77B4  cd4d40         CALL 404D             
  77B7  180a           JR 77C3               

L02_77B9:      ; vient de 02:77AA
  77B9  cdf836         CALL 36F8             
  77BC  eb             EX DE,HL              
  77BD  cd3172         CALL 7231             
  77C0  cda439         CALL 39A4             ; _FPDIV
L02_77C3:      ; vient de 02:77B7
  77C3  cd3972         CALL 7239             
  77C6  c1             POP BC                
  77C7  e1             POP HL                
  77C8  e5             PUSH HL               
  77C9  c5             PUSH BC               
  77CA  cb68           BIT 5,B               
  77CC  2806           JR Z,77D4             
  77CE  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  77D1  34             INC (HL)              
  77D2  18bd           JR 7791               

L02_77D4:      ; vient de 02:77CC
  77D4  cb58           BIT 3,B               
  77D6  2801           JR Z,77D9             
  77D8  24             INC H                 
L02_77D9:      ; vient de 02:77D6
  77D9  7c             LD A,H                
  77DA  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  77DE  b9             CP C                  
  77DF  ca4177         JP Z,7741             
  77E2  0c             INC C                 
L02_77E3:      ; vient de 02:783B, 02:783D, 02:7846
  77E3  c35777         JP 7757               

L02_77E6:      ; vient de 02:779C
  77E6  cb5d           BIT 3,L               
  77E8  2801           JR Z,77EB             
  77EA  3c             INC A                 
L02_77EB:      ; vient de 02:77E8
  77EB  b9             CP C                  
  77EC  2809           JR Z,77F7             
  77EE  f1             POP AF                
  77EF  cb6f           BIT 5,A               
  77F1  2816           JR Z,7809             
  77F3  41             LD B,C                
  77F4  c34277         JP 7742               

L02_77F7:      ; vient de 02:77EC
  77F7  f1             POP AF                
  77F8  f5             PUSH AF               
  77F9  cb6f           BIT 5,A               
  77FB  c29678         JP NZ,7896            
  77FE  cdcf7e         CALL 7ECF             
  7801  cd5f78         CALL 785F             
  7804  3820           JR C,7826             
  7806  c39678         JP 7896               

L02_7809:      ; vient de 02:77F1
  7809  f610           OR 10                 
  780B  c5             PUSH BC               
  780C  f5             PUSH AF               
  780D  78             LD A,B                
  780E  41             LD B,C                
  780F  ed43c0c0       LD (C0C0),BC          ; _OP6
  7813  4f             LD C,A                
  7814  f1             POP AF                
  7815  cd2476         CALL 7624             
  7818  f5             PUSH AF               
  7819  cde910         CALL 10E9             ; _OP3TOOP1
  781C  cd6014         CALL 1460             
  781F  2805           JR Z,7826             
  7821  cd5f78         CALL 785F             
  7824  300e           JR NC,7834            
L02_7826:      ; vient de 02:7804, 02:781F
  7826  f1             POP AF                
  7827  c1             POP BC                
  7828  cb77           BIT 6,A               
  782A  ca980e         JP Z,0E98             
  782D  f1             POP AF                
  782E  cdf321         CALL 21F3             
  7831  c37473         JP 7374               

L02_7834:      ; vient de 02:7824
  7834  f1             POP AF                
  7835  c1             POP BC                
  7836  f5             PUSH AF               
  7837  41             LD B,C                
  7838  0c             INC C                 
  7839  e608           AND 08                
  783B  18a6           JR 77E3               

  783D  28a4           JR Z,77E3             
  783F  3ac5c0         LD A,(C0C5)           ; _OP6+5
  7842  3c             INC A                 
  7843  32c5c0         LD (C0C5),A           ; _OP6+5
  7846  189b           JR 77E3               

L02_7848:      ; vient de 02:7874
  7848  c5             PUSH BC               
  7849  cd7b78         CALL 787B             
  784C  c1             POP BC                
  784D  fd7e00         LD A,(IY+0)           
  7850  f5             PUSH AF               
  7851  cdd436         CALL 36D4             
  7854  cd2d17         CALL 172D             
  7857  cd7e78         CALL 787E             
  785A  f1             POP AF                
  785B  fd7700         LD (IY+0),A           
  785E  c9             RET                   

L02_785F:      ; vient de 02:7801, 02:7821
  785F  cdaa10         CALL 10AA             ; _OP1TOOP3
  7862  cd4f23         CALL 234F             
  7865  cd1310         CALL 1013             
  7868  f5             PUSH AF               
  7869  cde910         CALL 10E9             ; _OP3TOOP1
  786C  f1             POP AF                
  786D  c9             RET                   

L02_786E:      ; utilisée seulement par du calcul de simult ; vient de 02:765B
  786E  cb58           BIT 3,B               
  7870  2009           JR NZ,787B            
  7872  cb48           BIT 1,B               
  7874  20d2           JR NZ,7848            
  7876  cb70           BIT 6,B               
  7878  ccf875         CALL Z,75F8           
L02_787B:      ; vient de 02:7849, 02:7870
  787B  cdf836         CALL 36F8             
L02_787E:      ; vient de 02:7857
  787E  47             LD B,A                
  787F  79             LD A,C                
  7880  32c4c0         LD (C0C4),A           ; _OP6+4
  7883  3ac5c0         LD A,(C0C5)           ; _OP6+5
  7886  f5             PUSH AF               
  7887  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  788A  32c5c0         LD (C0C5),A           ; _OP6+5
  788D  78             LD A,B                
  788E  cdc074         CALL 74C0             
  7891  f1             POP AF                
  7892  32c5c0         LD (C0C5),A           ; _OP6+5
  7895  c9             RET                   

L02_7896:      ; vient de 02:774F, 02:77FB, 02:7806
  7896  f1             POP AF                
  7897  cb77           BIT 6,A               
  7899  2824           JR Z,78BF             
  789B  f5             PUSH AF               
  789C  cdf321         CALL 21F3             
  789F  f1             POP AF                
  78A0  e1             POP HL                
  78A1  f5             PUSH AF               
  78A2  cdc711         CALL 11C7             ; _op1set1
L02_78A5:      ; vient de 02:78B6
  78A5  df             RST 18                
  78A6  cdf771         CALL 71F7             
  78A9  3e70           LD A,70               
  78AB  cd294d         CALL 4D29             
  78AE  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  78B1  35             DEC (HL)              
  78B2  2804           JR Z,78B8             
  78B4  2b             DEC HL                
  78B5  35             DEC (HL)              
  78B6  18ed           JR 78A5               

L02_78B8:      ; vient de 02:78B2
  78B8  f1             POP AF                
  78B9  e601           AND 01                
  78BB  c21d7a         JP NZ,7A1D            
  78BE  c9             RET                   

L02_78BF:      ; vient de 02:7899
  78BF  e1             POP HL                
  78C0  cb4f           BIT 1,A               
  78C2  c2f321         JP NZ,21F3            
  78C5  cb5f           BIT 3,A               
  78C7  c25679         JP NZ,7956            
  78CA  e5             PUSH HL               
  78CB  cb6f           BIT 5,A               
  78CD  2008           JR NZ,78D7            
  78CF  cbef           SET 5,A               
  78D1  010000         LD BC,0000            
  78D4  c34277         JP 7742               

L02_78D7:      ; vient de 02:78CD
  78D7  cdf321         CALL 21F3             
L02_78DA:      ; vient de 02:7902
  78DA  e1             POP HL                
  78DB  e5             PUSH HL               
  78DC  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  78E0  05             DEC B                 
  78E1  2823           JR Z,7906             
  78E3  4c             LD C,H                
L02_78E4:      ; vient de 02:7904
  78E4  ed43c0c0       LD (C0C0),BC          ; _OP6
  78E8  68             LD L,B                
  78E9  2c             INC L                 
  78EA  61             LD H,C                
  78EB  25             DEC H                 
  78EC  22c4c0         LD (C0C4),HL          ; _OP6+4
  78EF  cdf771         CALL 71F7             
  78F2  cd6876         CALL 7668             
  78F5  cd1d7a         CALL 7A1D             
  78F8  cd3972         CALL 7239             
  78FB  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  78FF  0d             DEC C                 
  7900  79             LD A,C                
  7901  b8             CP B                  
  7902  28d6           JR Z,78DA             
  7904  18de           JR 78E4               

L02_7906:      ; vient de 02:78E1
  7906  0601           LD B,01               
  7908  f1             POP AF                
  7909  f5             PUSH AF               
  790A  32c5c0         LD (C0C5),A           ; _OP6+5
L02_790D:      ; vient de 02:7937
  790D  0e01           LD C,01               
L02_790F:      ; vient de 02:7933
  790F  cd7473         CALL 7374             
  7912  ed43c0c0       LD (C0C0),BC          ; _OP6
  7916  79             LD A,C                
  7917  04             INC B                 
  7918  b8             CP B                  
  7919  3001           JR NC,791C            
  791B  78             LD A,B                
L02_791C:      ; vient de 02:7919
  791C  32c4c0         LD (C0C4),A           ; _OP6+4
  791F  dcf771         CALL C,71F7           
  7922  cd6876         CALL 7668             
  7925  cd3972         CALL 7239             
  7928  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  792C  3ac5c0         LD A,(C0C5)           ; _OP6+5
  792F  b9             CP C                  
  7930  2803           JR Z,7935             
  7932  0c             INC C                 
  7933  18da           JR 790F               

L02_7935:      ; vient de 02:7930
  7935  04             INC B                 
  7936  b8             CP B                  
  7937  20d4           JR NZ,790D            
  7939  c1             POP BC                
  793A  c38c75         JP 758C               

L02_793D:      ; vient de 02:7782, 02:7982
  793D  cdf616         CALL 16F6             
  7940  280c           JR Z,794E             
  7942  cd8639         CALL 3986             
  7945  cd9c22         CALL 229C             
  7948  cdf771         CALL 71F7             
  794B  c30340         JP 4003               

L02_794E:      ; vient de 02:7940
  794E  cf             RST 08                
  794F  cdf771         CALL 71F7             
L02_7952:      ; vient de 02:735A
  7952  cd8c39         CALL 398C             ; _FPSUB
  7955  c9             RET                   

L02_7956:      ; vient de 02:78C7
  7956  7c             LD A,H                
  7957  32c1c0         LD (C0C1),A           ; _OP6EXPM
  795A  32c5c0         LD (C0C5),A           ; _OP6+5
  795D  3c             INC A                 
  795E  32c0c0         LD (C0C0),A           ; _OP6
  7961  cdf771         CALL 71F7             
L02_7964:      ; vient de 02:7985
  7964  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7968  c5             PUSH BC               
  7969  0e01           LD C,01               
  796B  cd5172         CALL 7251             
  796E  c1             POP BC                
  796F  cd3d72         CALL 723D             
  7972  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7975  32c4c0         LD (C0C4),A           ; _OP6+4
  7978  3d             DEC A                 
  7979  caf321         JP Z,21F3             
  797C  32c1c0         LD (C0C1),A           ; _OP6EXPM
  797F  cd6576         CALL 7665             
  7982  cd3d79         CALL 793D             
  7985  18dd           JR 7964               

L02_7987:      ; utilisée seulement par du calcul de unitV ; vient de 02:5D50
  7987  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  798A  f5             PUSH AF               
  798B  cd8d73         CALL 738D             
  798E  f1             POP AF                
  798F  21c0c0         LD HL,C0C0            ; adresse de _OP6
  7992  3601           LD (HL),01            
  7994  23             INC HL                
  7995  77             LD (HL),A             
  7996  cdf616         CALL 16F6             
  7999  2003           JR NZ,799E            
  799B  cf             RST 08                
  799C  1803           JR 79A1               

L02_799E:      ; vient de 02:7999
  799E  cd1c12         CALL 121C             ; _OP2SET0
L02_79A1:      ; vient de 02:799C
  79A1  37             SCF                   
  79A2  1809           JR 79AD               

  79A4  db 3Eh,80h

L02_79A6:      ; vient de 02:5195
  79A6  32c5c0         LD (C0C5),A           ; _OP6+5
  79A9  3e09           LD A,09               
  79AB  183c           JR 79E9               

L02_79AD:      ; vient de 02:5534, 02:79A2
  79AD  f5             PUSH AF               
L02_79AE:      ; vient de 02:79D2
  79AE  cdf616         CALL 16F6             
  79B1  2806           JR Z,79B9             
  79B3  cd9c22         CALL 229C             
  79B6  cd9c22         CALL 229C             
L02_79B9:      ; vient de 02:79B1
  79B9  cd9172         CALL 7291             
  79BC  cdf616         CALL 16F6             
  79BF  c4b322         CALL NZ,22B3          
  79C2  f1             POP AF                
  79C3  f5             PUSH AF               
  79C4  cd6073         CALL 7360             
  79C7  cd7272         CALL 7272             
  79CA  2808           JR Z,79D4             
  79CC  cdf616         CALL 16F6             
  79CF  c4e321         CALL NZ,21E3          
  79D2  18da           JR 79AE               

L02_79D4:      ; vient de 02:79CA
  79D4  f1             POP AF                
  79D5  cdf616         CALL 16F6             
  79D8  c2f021         JP NZ,21F0            
  79DB  c9             RET                   

  79DC  3e02           LD A,02               
  79DE  1809           JR 79E9               

  79E0  3e03           LD A,03               
  79E2  1805           JR 79E9               

  79E4  3e01           LD A,01               
  79E6  1801           JR 79E9               

  79E8  af             XOR A                 
L02_79E9:      ; vient de 02:5AA1, 02:79AB, 02:79DE, 02:79E2, 02:79E6
  79E9  32c4c0         LD (C0C4),A           ; _OP6+4
L02_79EC:      ; vient de 02:79F8
  79EC  cdf771         CALL 71F7             
  79EF  cd9f72         CALL 729F             
  79F2  cdfb79         CALL 79FB             
  79F5  cd7272         CALL 7272             
  79F8  20f2           JR NZ,79EC            
  79FA  c9             RET                   

L02_79FB:      ; vient de 02:79F2
  79FB  3ac4c0         LD A,(C0C4)           ; _OP6+4
  79FE  fe01           CP 01                 
  7A00  dae30f         JP C,0FE3             
  7A03  cae00f         JP Z,0FE0             
  7A06  fe03           CP 03                 
  7A08  300a           JR NC,7A14            
  7A0A  cdd10f         CALL 0FD1             
  7A0D  c2d70f         JP NZ,0FD7            
  7A10  cdeb5c         CALL 5CEB             
  7A13  c9             RET                   

L02_7A14:      ; vient de 02:7A08
  7A14  2003           JR NZ,7A19            
  7A16  c3cf7e         JP 7ECF               

L02_7A19:      ; vient de 02:7A14
  7A19  fe05           CP 05                 
  7A1B  2005           JR NZ,7A22            
L02_7A1D:      ; vient de 00:357E, 02:777A, 02:78BB, 02:78F5, 02:7D21
  7A1D  3ea1           LD A,A1               
L02_7A1F:      ; vient de 02:7A2B, 02:7A31, 02:7A57
  7A1F  c39758         JP 5897               

L02_7A22:      ; vient de 02:7A1B
  7A22  da3645         JP C,4536             
  7A25  fe07           CP 07                 
  7A27  2004           JR NZ,7A2D            
  7A29  3ea4           LD A,A4               
  7A2B  18f2           JR 7A1F               

L02_7A2D:      ; vient de 02:7A27
  7A2D  3004           JR NC,7A33            
  7A2F  3ea3           LD A,A3               
  7A31  18ec           JR 7A1F               

L02_7A33:      ; vient de 02:7A2D
  7A33  fe09           CP 09                 
  7A35  201e           JR NZ,7A55            
  7A37  3ac5c0         LD A,(C0C5)           ; _OP6+5
  7A3A  57             LD D,A                
  7A3B  fe80           CP 80                 
  7A3D  cdf616         CALL 16F6             
  7A40  280a           JR Z,7A4C             
  7A42  3004           JR NC,7A48            
  7A44  cd1037         CALL 3710             
  7A47  c9             RET                   

L02_7A48:      ; vient de 02:7A42
  7A48  cd0638         CALL 3806             
  7A4B  c9             RET                   

L02_7A4C:      ; vient de 02:7A40
  7A4C  f5             PUSH AF               
  7A4D  dc0a37         CALL C,370A           
  7A50  f1             POP AF                
  7A51  d40038         CALL NC,3800          ; _RNDGUARD
  7A54  c9             RET                   

L02_7A55:      ; vient de 02:7A35
  7A55  3ea5           LD A,A5               
  7A57  18c6           JR 7A1F               

L02_7A59:      ; utilisée seulement par du calcul de ►Cyl ; vient de 02:5E39
  7A59  cd2112         CALL 1221             ; _OP1SET0
  7A5C  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7A5F  fe02           CP 02                 
  7A61  2806           JR Z,7A69             
  7A63  010103         LD BC,0301            
  7A66  cdfb71         CALL 71FB             
L02_7A69:      ; vient de 02:7A61
  7A69  cd6674         CALL 7466             
L02_7A6C:      ; vient de 02:5E2C
  7A6C  cded7a         CALL 7AED             
  7A6F  cda57a         CALL 7AA5             
L02_7A72:      ; vient de 02:5E66
  7A72  cded7a         CALL 7AED             
  7A75  cd4914         CALL 1449             
  7A78  cdb17a         CALL 7AB1             
  7A7B  cd2112         CALL 1221             ; _OP1SET0
  7A7E  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7A81  fe02           CP 02                 
  7A83  2809           JR Z,7A8E             
  7A85  010103         LD BC,0301            
  7A88  cdfb71         CALL 71FB             
  7A8B  cda439         CALL 39A4             ; _FPDIV
L02_7A8E:      ; vient de 02:7A83
  7A8E  cd1e35         CALL 351E             ; _ACOS
  7A91  cd6674         CALL 7466             
  7A94  cd8d73         CALL 738D             
  7A97  184f           JR 7AE8               

L02_7A99:      ; vient de 00:3584
  7A99  cddb21         CALL 21DB             
  7A9C  cd6674         CALL 7466             
  7A9F  cde321         CALL 21E3             
L02_7AA2:      ; vient de 00:358A
  7AA2  cd2435         CALL 3524             
L02_7AA5:      ; vient de 02:7A6F
  7AA5  cde30f         CALL 0FE3             
  7AA8  cde87a         CALL 7AE8             
  7AAB  cd1e11         CALL 111E             ; _OP2TOOP1
  7AAE  cde30f         CALL 0FE3             
L02_7AB1:      ; vient de 02:745D, 02:7A78, 02:7ADE
  7AB1  010102         LD BC,0201            
L02_7AB4:      ; vient de 02:7AEB
  7AB4  c35172         JP 7251               

L02_7AB7:      ; vient de 00:3590
  7AB7  cddb21         CALL 21DB             
  7ABA  cd6a37         CALL 376A             ; _SIN
  7ABD  cd7e10         CALL 107E             ; _OP1TOOP4
  7AC0  cd1e11         CALL 111E             ; _OP2TOOP1
  7AC3  cd7023         CALL 2370             
  7AC6  ef             RST 28                
  7AC7  cd6674         CALL 7466             
  7ACA  cddf10         CALL 10DF             ; _OP4TOOP1
  7ACD  ef             RST 28                
  7ACE  cd0e11         CALL 110E             ; _OP1TOOP6
  7AD1  cddb21         CALL 21DB             
  7AD4  cd6a37         CALL 376A             ; _SIN
  7AD7  cd8710         CALL 1087             ; _OP2TOOP4
  7ADA  cdd210         CALL 10D2             ; _OP6TOOP2
  7ADD  ef             RST 28                
  7ADE  cdb17a         CALL 7AB1             
  7AE1  cddf10         CALL 10DF             ; _OP4TOOP1
  7AE4  ef             RST 28                
  7AE5  cdf321         CALL 21F3             
L02_7AE8:      ; vient de 02:7454, 02:7A97, 02:7AA8
  7AE8  010101         LD BC,0101            
  7AEB  18c7           JR 7AB4               

L02_7AED:      ; vient de 02:7A6C, 02:7A72
  7AED  cd3622         CALL 2236             
  7AF0  010102         LD BC,0201            
  7AF3  cdfb71         CALL 71FB             
  7AF6  cf             RST 08                
  7AF7  010101         LD BC,0101            
  7AFA  cdfb71         CALL 71FB             
  7AFD  cde837         CALL 37E8             
  7B00  cde30f         CALL 0FE3             
  7B03  2194c0         LD HL,C094            ; adresse de _OP2
  7B06  cb86           RES 0,(HL)            
  7B08  c3c221         JP 21C2               

L02_7B0B:      ; vient de 00:3716, 02:5293, 02:5D2E
  7B0B  3ac0c0         LD A,(C0C0)           ; _OP6
  7B0E  32c8c0         LD (C0C8),A           ; _OP6+8
L02_7B11:      ; vient de 02:7B14
  7B11  cd7272         CALL 7272             
  7B14  20fb           JR NZ,7B11            
  7B16  c9             RET                   

L02_7B17:      ; utilisée seulement par du calcul de aug ; vient de 02:524A
  7B17  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7B1A  47             LD B,A                
  7B1B  3ac4c0         LD A,(C0C4)           ; _OP6+4
  7B1E  4f             LD C,A                
  7B1F  c5             PUSH BC               
L02_7B20:      ; vient de 02:7B36, 02:7B59
  7B20  cdee71         CALL 71EE             
  7B23  cd4272         CALL 7242             
  7B26  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7B29  3d             DEC A                 
  7B2A  32c8c0         LD (C0C8),A           ; _OP6+8
  7B2D  3ac4c0         LD A,(C0C4)           ; _OP6+4
  7B30  3d             DEC A                 
  7B31  2805           JR Z,7B38             
  7B33  32c4c0         LD (C0C4),A           ; _OP6+4
  7B36  18e8           JR 7B20               

L02_7B38:      ; vient de 02:7B31, 02:7B4B
  7B38  ed4bc8c0       LD BC,(C0C8)          ; _OP6+8
  7B3C  cdfb71         CALL 71FB             
  7B3F  cd4272         CALL 7242             
  7B42  2ac8c0         LD HL,(C0C8)          ; _OP6+8
  7B45  2d             DEC L                 
  7B46  2805           JR Z,7B4D             
  7B48  22c8c0         LD (C0C8),HL          ; _OP6+8
  7B4B  18eb           JR 7B38               

L02_7B4D:      ; vient de 02:7B46
  7B4D  c1             POP BC                
  7B4E  25             DEC H                 
  7B4F  c8             RET Z                 
  7B50  69             LD L,C                
  7B51  22c4c0         LD (C0C4),HL          ; _OP6+4
  7B54  68             LD L,B                
  7B55  22c8c0         LD (C0C8),HL          ; _OP6+8
  7B58  c5             PUSH BC               
  7B59  18c5           JR 7B20               

L02_7B5B:      ; vient de 00:393E, 02:4CEA, 02:4CF4
  7B5B  cdc90f         CALL 0FC9             
  7B5E  ca5b14         JP Z,145B             
  7B61  c36014         JP 1460               

L02_7B64:      ; vient de 02:5270, 02:586A
  7B64  0604           LD B,04               
  7B66  cdd436         CALL 36D4             
  7B69  1815           JR 7B80               

L02_7B6B:      ; vient de 02:56D7, 02:6381, 02:645A
  7B6B  cdf836         CALL 36F8             
  7B6E  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B71  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B74  cd211c         CALL 1C21             ; _GETB_AHL
  7B77  e61f           AND 1F                
  7B79  2831           JR Z,7BAC             
L02_7B7B:      ; vient de 02:5A33, 02:5A67, 02:5F97, 02:7BAF, 02:7E18
  7B7B  cdd436         CALL 36D4             
L02_7B7E:      ; vient de 02:5D71, 02:5EBF, 02:7E73, 02:7EC2
  7B7E  0606           LD B,06               
L02_7B80:      ; vient de 02:5B38, 02:5D9B, 02:7B69
  7B80  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B83  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B86  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7B89  cd211c         CALL 1C21             ; _GETB_AHL
  7B8C  e601           AND 01                
  7B8E  b0             OR B                  
  7B8F  f5             PUSH AF               
  7B90  cdf836         CALL 36F8             
  7B93  47             LD B,A                
  7B94  f1             POP AF                
  7B95  cd0021         CALL 2100             
  7B98  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B9B  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7B9E  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7BA1  eb             EX DE,HL              
  7BA2  2b             DEC HL                
  7BA3  2b             DEC HL                
  7BA4  af             XOR A                 
  7BA5  cd0f19         CALL 190F             ; _SET_MM_NUM_BYTES
  7BA8  cd643d         CALL 3D64             ; _mm_ldir
  7BAB  c9             RET                   

L02_7BAC:      ; vient de 02:7B79
  7BAC  cdf616         CALL 16F6             
  7BAF  28ca           JR Z,7B7B             
  7BB1  cdd436         CALL 36D4             
  7BB4  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7BB7  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7BBA  f5             PUSH AF               
  7BBB  e5             PUSH HL               
  7BBC  cdf836         CALL 36F8             
  7BBF  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7BC2  cdce18         CALL 18CE             ; _inc_ptr_ahl
  7BC5  f5             PUSH AF               
  7BC6  e5             PUSH HL               
  7BC7  2ac0c0         LD HL,(C0C0)          ; _OP6
  7BCA  cd7816         CALL 1678             
  7BCD  e5             PUSH HL               
  7BCE  cd1c12         CALL 121C             ; _OP2SET0
  7BD1  c1             POP BC                
  7BD2  e1             POP HL                
  7BD3  f1             POP AF                
  7BD4  c5             PUSH BC               
L02_7BD5:      ; vient de 02:7C0B
  7BD5  cd2a35         CALL 352A             ; _ABS_MOV10TOOP1
  7BD8  cdf10f         CALL 0FF1             
  7BDB  c1             POP BC                
  7BDC  e1             POP HL                
  7BDD  f1             POP AF                
  7BDE  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7BE1  cd1235         CALL 3512             
  7BE4  f5             PUSH AF               
  7BE5  e5             PUSH HL               
  7BE6  c5             PUSH BC               
  7BE7  cd1436         CALL 3614             ; _ABS_MOVFROP1
  7BEA  2194c0         LD HL,C094            ; adresse de _OP2
  7BED  2293c3         LD (C393),HL          
  7BF0  cd0e36         CALL 360E             ; _ABS_MOV10B
  7BF3  e1             POP HL                
  7BF4  010100         LD BC,0001            
  7BF7  b7             OR A                  
  7BF8  ed42           SBC HL,BC             
  7BFA  d1             POP DE                
  7BFB  c1             POP BC                
  7BFC  c8             RET Z                 
  7BFD  2289c0         LD (C089),HL          ; _OP1
  7C00  cdfc35         CALL 35FC             
  7C03  f5             PUSH AF               
  7C04  e5             PUSH HL               
  7C05  2a89c0         LD HL,(C089)          ; _OP1
  7C08  e5             PUSH HL               
  7C09  eb             EX DE,HL              
  7C0A  78             LD A,B                
  7C0B  18c8           JR 7BD5               

L02_7C0D:      ; vient de 00:3596
  7C0D  f5             PUSH AF               
  7C0E  2ac0c0         LD HL,(C0C0)          ; _OP6
  7C11  e5             PUSH HL               
  7C12  6c             LD L,H                
  7C13  22c0c0         LD (C0C0),HL          ; _OP6
  7C16  cd8973         CALL 7389             
  7C19  e1             POP HL                
  7C1A  22c0c0         LD (C0C0),HL          ; _OP6
  7C1D  22c8c0         LD (C0C8),HL          ; _OP6+8
  7C20  6c             LD L,H                
  7C21  1814           JR 7C37               

L02_7C23:      ; vient de 02:5FC0
  7C23  f5             PUSH AF               
  7C24  2ac0c0         LD HL,(C0C0)          ; _OP6
  7C27  e5             PUSH HL               
  7C28  cd8973         CALL 7389             
  7C2B  e1             POP HL                
  7C2C  22c0c0         LD (C0C0),HL          ; _OP6
  7C2F  22c8c0         LD (C0C8),HL          ; _OP6+8
  7C32  7c             LD A,H                
  7C33  bd             CP L                  
  7C34  3801           JR C,7C37             
  7C36  6c             LD L,H                
L02_7C37:      ; vient de 02:7C21, 02:7C34
  7C37  2600           LD H,00               
  7C39  cdd417         CALL 17D4             
  7C3C  ef             RST 28                
  7C3D  cdbf11         CALL 11BF             ; _OP2SET3
  7C40  21f3fb         LD HL,FBF3            
  7C43  2295c0         LD (C095),HL          ; _OP2EXPM
  7C46  ef             RST 28                
  7C47  cd4f22         CALL 224F             
  7C4A  010101         LD BC,0101            
L02_7C4D:      ; vient de 02:7CF7
  7C4D  ed43c0c0       LD (C0C0),BC          ; _OP6
  7C51  c5             PUSH BC               
  7C52  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7C55  47             LD B,A                
  7C56  3ac9c0         LD A,(C0C9)           ; _OP6+9
  7C59  4f             LD C,A                
  7C5A  3e08           LD A,08               
  7C5C  cd2476         CALL 7624             
  7C5F  cd4f23         CALL 234F             
  7C62  cde910         CALL 10E9             ; _OP3TOOP1
  7C65  cd1910         CALL 1019             
  7C68  c1             POP BC                
  7C69  c5             PUSH BC               
  7C6A  3802           JR C,7C6E             
  7C6C  2013           JR NZ,7C81            
L02_7C6E:      ; vient de 02:7C6A, 02:7C7B
  7C6E  c5             PUSH BC               
  7C6F  cd7473         CALL 7374             
  7C72  cd3d72         CALL 723D             
  7C75  c1             POP BC                
  7C76  04             INC B                 
  7C77  3ac9c0         LD A,(C0C9)           ; _OP6+9
  7C7A  b8             CP B                  
  7C7B  30f1           JR NC,7C6E            
  7C7D  c1             POP BC                
  7C7E  c3f07c         JP 7CF0               

L02_7C81:      ; vient de 02:7C6C
  7C81  ed43c0c0       LD (C0C0),BC          ; _OP6
  7C85  cdf771         CALL 71F7             
  7C88  df             RST 18                
  7C89  c1             POP BC                
L02_7C8A:      ; vient de 02:7CB8
  7C8A  c5             PUSH BC               
  7C8B  cdf836         CALL 36F8             
  7C8E  cdfe71         CALL 71FE             
  7C91  cdf616         CALL 16F6             
  7C94  2008           JR NZ,7C9E            
  7C96  cd4f23         CALL 234F             
  7C99  cda439         CALL 39A4             ; _FPDIV
  7C9C  180d           JR 7CAB               

L02_7C9E:      ; vient de 02:7C94
  7C9E  cd6823         CALL 2368             
  7CA1  df             RST 18                
  7CA2  cde910         CALL 10E9             ; _OP3TOOP1
  7CA5  cd9010         CALL 1090             ; _OP4TOOP2
  7CA8  cd4d40         CALL 404D             
L02_7CAB:      ; vient de 02:7C9C
  7CAB  c1             POP BC                
  7CAC  c5             PUSH BC               
  7CAD  cd3d72         CALL 723D             
  7CB0  c1             POP BC                
  7CB1  0c             INC C                 
  7CB2  2806           JR Z,7CBA             
  7CB4  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7CB7  b9             CP C                  
  7CB8  30d0           JR NC,7C8A            
L02_7CBA:      ; vient de 02:7CB2
  7CBA  cdb621         CALL 21B6             
  7CBD  f1             POP AF                
  7CBE  f5             PUSH AF               
  7CBF  3811           JR C,7CD2             
  7CC1  3e01           LD A,01               
  7CC3  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  7CC6  77             LD (HL),A             
L02_7CC7:      ; vient de 02:7CD0
  7CC7  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7CCA  be             CP (HL)               
  7CCB  2805           JR Z,7CD2             
  7CCD  cdff7c         CALL 7CFF             
  7CD0  18f5           JR 7CC7               

L02_7CD2:      ; vient de 02:7CBF, 02:7CCB
  7CD2  3ac1c0         LD A,(C0C1)           ; _OP6EXPM
  7CD5  3c             INC A                 
  7CD6  21c5c0         LD HL,C0C5            ; adresse de _OP6+5
  7CD9  77             LD (HL),A             
L02_7CDA:      ; vient de 02:7CE3
  7CDA  3ac9c0         LD A,(C0C9)           ; _OP6+9
  7CDD  be             CP (HL)               
  7CDE  3805           JR C,7CE5             
  7CE0  cdff7c         CALL 7CFF             
  7CE3  18f5           JR 7CDA               

L02_7CE5:      ; vient de 02:7CDE
  7CE5  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7CE9  04             INC B                 
  7CEA  3ac9c0         LD A,(C0C9)           ; _OP6+9
  7CED  b8             CP B                  
  7CEE  380a           JR C,7CFA             
L02_7CF0:      ; vient de 02:7C7E
  7CF0  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7CF3  0c             INC C                 
  7CF4  2804           JR Z,7CFA             
  7CF6  b9             CP C                  
  7CF7  d24d7c         JP NC,7C4D            
L02_7CFA:      ; vient de 02:7CEE, 02:7CF4
  7CFA  cdf321         CALL 21F3             
  7CFD  f1             POP AF                
  7CFE  c9             RET                   

L02_7CFF:      ; vient de 02:7CCD, 02:7CE0
  7CFF  3ac8c0         LD A,(C0C8)           ; _OP6+8
  7D02  32c4c0         LD (C0C4),A           ; _OP6+4
L02_7D05:      ; vient de 02:7D40, 02:7D42
  7D05  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7D09  3ac4c0         LD A,(C0C4)           ; _OP6+4
  7D0C  4f             LD C,A                
  7D0D  cdfb71         CALL 71FB             
  7D10  df             RST 18                
  7D11  ed4bc0c0       LD BC,(C0C0)          ; _OP6
  7D15  3ac5c0         LD A,(C0C5)           ; _OP6+5
  7D18  47             LD B,A                
  7D19  cdfb71         CALL 71FB             
  7D1C  3e70           LD A,70               
  7D1E  cd294d         CALL 4D29             
  7D21  cd1d7a         CALL 7A1D             
  7D24  df             RST 18                
  7D25  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
  7D29  cdfb71         CALL 71FB             
  7D2C  3e60           LD A,60               
  7D2E  cd294d         CALL 4D29             
  7D31  ed4bc4c0       LD BC,(C0C4)          ; _OP6+4
  7D35  cd3d72         CALL 723D             
  7D38  21c4c0         LD HL,C0C4            ; adresse de _OP6+4
  7D3B  35             DEC (HL)              
  7D3C  3ac0c0         LD A,(C0C0)           ; _OP6
  7D3F  be             CP (HL)               
  7D40  38c3           JR C,7D05             
  7D42  28c1           JR Z,7D05             
  7D44  23             INC HL                
  7D45  34             INC (HL)              
  7D46  c9             RET                   

L02_7D47:      ; fonction d'une matrice : appliquée aux valeurs propres, matrice reconstruite ; vient de 02:5F1E
  7D47  f5             PUSH AF               
  7D48  cdfd59         CALL 59FD             
  7D4B  3ac0c0         LD A,(C0C0)           ; _OP6
  7D4E  67             LD H,A                
  7D4F  6f             LD L,A                
  7D50  cd521f         CALL 1F52             
  7D53  cd3657         CALL 5736             
  7D56  cdfb16         CALL 16FB             
  7D59  eb             EX DE,HL              
  7D5A  78             LD A,B                
  7D5B  cdfe36         CALL 36FE             
  7D5E  3ac0c0         LD A,(C0C0)           ; _OP6
  7D61  32c1c0         LD (C0C1),A           ; _OP6EXPM
L02_7D64:      ; vient de 02:7D8B
  7D64  cdeb0f         CALL 0FEB             
  7D67  3ac0c0         LD A,(C0C0)           ; _OP6
  7D6A  32c2c0         LD (C0C2),A           ; _OP6EXPL
L02_7D6D:      ; vient de 02:7D74
  7D6D  cd3035         CALL 3530             
  7D70  21c2c0         LD HL,C0C2            ; adresse de _OP6EXPL
  7D73  35             DEC (HL)              
  7D74  20f7           JR NZ,7D6D            
  7D76  cd3635         CALL 3536             
  7D79  cd3622         CALL 2236             
  7D7C  f1             POP AF                
  7D7D  f5             PUSH AF               
  7D7E  cdd07d         CALL 7DD0             
  7D81  cdc221         CALL 21C2             
  7D84  cd3c35         CALL 353C             
  7D87  21c1c0         LD HL,C0C1            ; adresse de _OP6EXPM
  7D8A  35             DEC (HL)              
  7D8B  20d7           JR NZ,7D64            
  7D8D  f1             POP AF                
  7D8E  cddb21         CALL 21DB             
  7D91  d7             RST 10                
  7D92  cbfe           SET 7,(HL)            
  7D94  cdf836         CALL 36F8             
  7D97  cdda36         CALL 36DA             
  7D9A  cdd436         CALL 36D4             
  7D9D  cdfe36         CALL 36FE             
  7DA0  3ac0c0         LD A,(C0C0)           ; _OP6
  7DA3  67             LD H,A                
  7DA4  6f             LD L,A                
  7DA5  cd354f         CALL 4F35             
  7DA8  cd2c58         CALL 582C             
  7DAB  cde072         CALL 72E0             
  7DAE  cdd621         CALL 21D6             
  7DB1  cddb21         CALL 21DB             
  7DB4  cd4a22         CALL 224A             
  7DB7  cdfd59         CALL 59FD             
  7DBA  cdd10f         CALL 0FD1             
  7DBD  cd2d17         CALL 172D             
  7DC0  cdcf59         CALL 59CF             
  7DC3  cdd121         CALL 21D1             
  7DC6  cdfb16         CALL 16FB             
  7DC9  cdba54         CALL 54BA             
  7DCC  cdfa37         CALL 37FA             
  7DCF  c9             RET                   

L02_7DD0:      ; applique e^, sin ou cos (jeton dans A) à OP1 ; vient de 02:7D7E
  7DD0  f5             PUSH AF               
  7DD1  cd6514         CALL 1465             
  7DD4  2804           JR Z,7DDA             
  7DD6  f1             POP AF                
  7DD7  c39758         JP 5897               

L02_7DDA:      ; vient de 02:7DD4
  7DDA  f1             POP AF                
  7DDB  fea7           CP A7                 
  7DDD  2005           JR NZ,7DE4            
  7DDF  cdf239         CALL 39F2             ; _ETOX
  7DE2  180a           JR 7DEE               

L02_7DE4:      ; vient de 02:7DDD
  7DE4  f5             PUSH AF               
  7DE5  cdaa39         CALL 39AA             
  7DE8  f1             POP AF                
  7DE9  feaa           CP AA                 
  7DEB  c41e11         CALL NZ,111E          ; _OP2TOOP1
L02_7DEE:      ; vient de 02:7DE2
  7DEE  c3ee0f         JP 0FEE               

L02_7DF1:      ; vient de 02:511B
  7DF1  cdfb16         CALL 16FB             
L02_7DF4:      ; vient de 02:5116
  7DF4  cd7614         CALL 1476             
  7DF7  c29c0e         JP NZ,0E9C            
  7DFA  cdda3c         CALL 3CDA             ; _CONVOP1
  7DFD  21ff00         LD HL,00FF            
  7E00  b7             OR A                  
  7E01  ed52           SBC HL,DE             
  7E03  da9c0e         JP C,0E9C             
  7E06  7b             LD A,E                
  7E07  f5             PUSH AF               
  7E08  cde910         CALL 10E9             ; _OP3TOOP1
  7E0B  cdd957         CALL 57D9             
  7E0E  280d           JR Z,7E1D             
  7E10  7c             LD A,H                
  7E11  bd             CP L                  
  7E12  c2bc0e         JP NZ,0EBC            
  7E15  cd2c58         CALL 582C             
  7E18  cd7b7b         CALL 7B7B             
  7E1B  1803           JR 7E20               

L02_7E1D:      ; vient de 02:7E0E
  7E1D  cd4022         CALL 2240             
L02_7E20:      ; vient de 02:7E1B
  7E20  2ac0c0         LD HL,(C0C0)          ; _OP6
  7E23  f1             POP AF                
  7E24  b7             OR A                  
  7E25  2009           JR NZ,7E30            
  7E27  22c8c0         LD (C0C8),HL          ; _OP6+8
  7E2A  cde873         CALL 73E8             
  7E2D  c3db21         JP 21DB               

L02_7E30:      ; vient de 02:7E25
  7E30  57             LD D,A                
  7E31  0608           LD B,08               
L02_7E33:      ; vient de 02:7E35
  7E33  05             DEC B                 
  7E34  17             RLA                   
  7E35  30fc           JR NC,7E33            
  7E37  c5             PUSH BC               
  7E38  d5             PUSH DE               
  7E39  cdd436         CALL 36D4             
  7E3C  cdfe36         CALL 36FE             
  7E3F  cdda36         CALL 36DA             
  7E42  2ac0c0         LD HL,(C0C0)          ; _OP6
  7E45  e5             PUSH HL               
  7E46  cd3158         CALL 5831             
  7E49  eb             EX DE,HL              
  7E4A  cd3657         CALL 5736             
  7E4D  010001         LD BC,0100            
L02_7E50:      ; vient de 02:7E5F
  7E50  e1             POP HL                
  7E51  f1             POP AF                
  7E52  f5             PUSH AF               
  7E53  a0             AND B                 
  7E54  200b           JR NZ,7E61            
  7E56  e5             PUSH HL               
  7E57  c5             PUSH BC               
  7E58  cdac7e         CALL 7EAC             
  7E5B  c1             POP BC                
  7E5C  0c             INC C                 
  7E5D  cb20           SLA B                 
  7E5F  18ef           JR 7E50               

L02_7E61:      ; vient de 02:7E54
  7E61  c5             PUSH BC               
  7E62  e5             PUSH HL               
  7E63  cdf616         CALL 16F6             
  7E66  f5             PUSH AF               
  7E67  cc451f         CALL Z,1F45           
  7E6A  f1             POP AF                
  7E6B  c4521f         CALL NZ,1F52          
  7E6E  eb             EX DE,HL              
  7E6F  78             LD A,B                
  7E70  cd4235         CALL 3542             
  7E73  cd7e7b         CALL 7B7E             
  7E76  cd4022         CALL 2240             
L02_7E79:      ; vient de 02:7EAA
  7E79  e1             POP HL                
  7E7A  c1             POP BC                
L02_7E7B:      ; vient de 02:7E9B
  7E7B  d1             POP DE                
  7E7C  f1             POP AF                
  7E7D  b9             CP C                  
  7E7E  200c           JR NZ,7E8C            
  7E80  cdd621         CALL 21D6             
  7E83  cd5423         CALL 2354             
  7E86  cd9623         CALL 2396             
  7E89  c3f759         JP 59F7               

L02_7E8C:      ; vient de 02:7E7E
  7E8C  f5             PUSH AF               
  7E8D  d5             PUSH DE               
  7E8E  c5             PUSH BC               
  7E8F  e5             PUSH HL               
  7E90  cdac7e         CALL 7EAC             
  7E93  e1             POP HL                
  7E94  c1             POP BC                
  7E95  f1             POP AF                
  7E96  f5             PUSH AF               
  7E97  0c             INC C                 
  7E98  cb20           SLA B                 
  7E9A  a0             AND B                 
  7E9B  28de           JR Z,7E7B             
  7E9D  c5             PUSH BC               
  7E9E  e5             PUSH HL               
  7E9F  cd4835         CALL 3548             
  7EA2  cdfe36         CALL 36FE             
  7EA5  e1             POP HL                
  7EA6  e5             PUSH HL               
  7EA7  cdaf7e         CALL 7EAF             
  7EAA  18cd           JR 7E79               

L02_7EAC:      ; vient de 02:7E58, 02:7E90
  7EAC  cd2117         CALL 1721             
L02_7EAF:      ; vient de 02:7EA7
  7EAF  cd354f         CALL 4F35             
  7EB2  cde072         CALL 72E0             
  7EB5  cdf836         CALL 36F8             
  7EB8  f5             PUSH AF               
  7EB9  e5             PUSH HL               
  7EBA  cdd436         CALL 36D4             
  7EBD  cdfe36         CALL 36FE             
  7EC0  e1             POP HL                
  7EC1  f1             POP AF                
  7EC2  cd7e7b         CALL 7B7E             
  7EC5  cdec36         CALL 36EC             
  7EC8  cdfe36         CALL 36FE             
  7ECB  c9             RET                   

L02_7ECC:      ; vient de 02:73A1, 02:7626, 02:763D, 02:764A
  7ECC  cdf771         CALL 71F7             
L02_7ECF:      ; vient de 02:77FE, 02:7A16
  7ECF  cdc90f         CALL 0FC9             
  7ED2  cc9840         CALL Z,4098           
  7ED5  c3ea15         JP 15EA               

L02_7ED8:      ; vient de 02:64AE
  7ED8  fdcb0776       BIT 6,(IY+7)          
  7EDC  c2d90e         JP NZ,0ED9            
  7EDF  cdd37f         CALL 7FD3             
  7EE2  cd1910         CALL 1019             
  7EE5  2811           JR Z,7EF8             
  7EE7  f5             PUSH AF               
  7EE8  3a9fc0         LD A,(C09F)           ; _OP3
  7EEB  e680           AND 80                
  7EED  2006           JR NZ,7EF5            
  7EEF  f1             POP AF                
  7EF0  3806           JR C,7EF8             
L02_7EF2:      ; vient de 02:7EF6, 02:7F92
  7EF2  c3a00e         JP 0EA0               

L02_7EF5:      ; vient de 02:7EED
  7EF5  f1             POP AF                
  7EF6  38fa           JR C,7EF2             
L02_7EF8:      ; vient de 02:7EE5, 02:7EF0
  7EF8  cda03d         CALL 3DA0             
  7EFB  210000         LD HL,0000            
  7EFE  cd131f         CALL 1F13             
  7F01  cd4022         CALL 2240             
  7F04  cdd016         CALL 16D0             
  7F07  cd9638         CALL 3896             
  7F0A  cd1439         CALL 3914             
  7F0D  fdcb07f6       SET 6,(IY+7)          
  7F11  21f57f         LD HL,7FF5            
  7F14  cd410f         CALL 0F41             
  7F17  cd1c12         CALL 121C             ; _OP2SET0
  7F1A  cd4a22         CALL 224A             
  7F1D  cdbe3d         CALL 3DBE             
  7F20  cdf035         CALL 35F0             
L02_7F23:      ; vient de 02:7FD0
  7F23  cf             RST 08                
  7F24  cd9638         CALL 3896             
  7F27  d7             RST 10                
  7F28  eb             EX DE,HL              
  7F29  78             LD A,B                
  7F2A  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7F2D  2194c0         LD HL,C094            ; adresse de _OP2
  7F30  af             XOR A                 
  7F31  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7F34  cd0e36         CALL 360E             ; _ABS_MOV10B
  7F37  cdfa34         CALL 34FA             
  7F3A  2a93d2         LD HL,(D293)          
  7F3D  e5             PUSH HL               
  7F3E  cd3839         CALL 3938             
  7F41  e1             POP HL                
  7F42  2293d2         LD (D293),HL          
  7F45  cd1a17         CALL 171A             
  7F48  cdd016         CALL 16D0             
  7F4B  cd9916         CALL 1699             
  7F4E  cd1216         CALL 1612             
  7F51  cd0e11         CALL 110E             ; _OP1TOOP6
  7F54  cd1a39         CALL 391A             
  7F57  d7             RST 10                
  7F58  c5             PUSH BC               
  7F59  78             LD A,B                
  7F5A  eb             EX DE,HL              
  7F5B  e5             PUSH HL               
  7F5C  cd943d         CALL 3D94             
  7F5F  42             LD B,D                
  7F60  4b             LD C,E                
  7F61  03             INC BC                
  7F62  3e04           LD A,04               
  7F64  cd261a         CALL 1A26             
  7F67  e1             POP HL                
  7F68  c1             POP BC                
  7F69  3e04           LD A,04               
  7F6B  cd0035         CALL 3500             
  7F6E  cd2369         CALL 6923             
  7F71  cd3a3d         CALL 3D3A             ; _SET_ABS_DEST_ADDR
  7F74  21c0c0         LD HL,C0C0            ; adresse de _OP6
  7F77  af             XOR A                 
  7F78  cd0119         CALL 1901             ; _SET_ABS_SRC_ADDR
  7F7B  cd0e36         CALL 360E             ; _ABS_MOV10B
  7F7E  cdf035         CALL 35F0             
  7F81  cdd235         CALL 35D2             
  7F84  cdd915         CALL 15D9             
  7F87  f5             PUSH AF               
  7F88  f7             RST 30                
  7F89  cd0635         CALL 3506             
  7F8C  cde435         CALL 35E4             
  7F8F  cd1910         CALL 1019             
  7F92  caf27e         JP Z,7EF2             
  7F95  cdf035         CALL 35F0             
  7F98  cdd835         CALL 35D8             
  7F9B  cd1910         CALL 1019             
  7F9E  282c           JR Z,7FCC             
  7FA0  3805           JR C,7FA7             
  7FA2  f1             POP AF                
  7FA3  2805           JR Z,7FAA             
  7FA5  1826           JR 7FCD               

L02_7FA7:      ; vient de 02:7FA0
  7FA7  f1             POP AF                
  7FA8  2823           JR Z,7FCD             
L02_7FAA:      ; vient de 02:7FA3
  7FAA  cd670f         CALL 0F67             
  7FAD  fdcb07b6       RES 6,(IY+7)          
  7FB1  cd9638         CALL 3896             
  7FB4  cd4e38         CALL 384E             
  7FB7  cd3239         CALL 3932             
  7FBA  cdc43d         CALL 3DC4             
  7FBD  cdfa34         CALL 34FA             
  7FC0  cdd716         CALL 16D7             
  7FC3  cd1a39         CALL 391A             
  7FC6  114600         LD DE,0046            
  7FC9  c30222         JP 2202               

L02_7FCC:      ; vient de 02:7F9E
  7FCC  f1             POP AF                
L02_7FCD:      ; vient de 02:7FA5, 02:7FA8
  7FCD  cdf035         CALL 35F0             
  7FD0  c3237f         JP 7F23               

L02_7FD3:      ; vient de 00:350C, 02:7EDF
  7FD3  cd9916         CALL 1699             
  7FD6  cd6014         CALL 1460             
  7FD9  caa00e         JP Z,0EA0             
  7FDC  cdaa10         CALL 10AA             ; _OP1TOOP3
  7FDF  cdb621         CALL 21B6             
  7FE2  cd9916         CALL 1699             
  7FE5  cf             RST 08                
  7FE6  cdb621         CALL 21B6             
  7FE9  cd9916         CALL 1699             
  7FEC  cd4f22         CALL 224F             
  7FEF  cd4a22         CALL 224A             
  7FF2  c34522         JP 2245               

L02_7FF5:      ; reprise après une erreur, filet posé en 02:7F11
  7FF5  fdcb07b6       RES 6,(IY+7)          
  7FF9  cdf522         CALL 22F5             
  7FFC  c3ac62         JP 62AC               

  7FFF  db FFh

