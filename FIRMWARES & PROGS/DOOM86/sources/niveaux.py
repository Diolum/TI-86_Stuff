"""Les niveaux du jeu : cartes originales.

Un niveau : secteurs (nom, sol, plafond, contour dans le sens trigonometrique, trous dans l'autre sens), portes
(secteur, hauteur du plafond ouvert, genre : 0 porte, 1 rouge, 2 passage secret, 3 bleue, 4 jaune), choses (genre, x, y),
depart (x, y, angle, 64 = nord), stype (secteur -> bits : 1 secret, 2 sol toxique), nom, suivant et secret (numeros des
niveaux ou menent la sortie et la sortie secrete, None : fin du jeu).
Genres des choses : 1 soldat, 2 diable, 3 sergent, 4 demon, 5 spectre, 6 baron ; 10 chargeur, 11 trousse,
12 armure verte, 13 cle rouge, 14 interrupteur de sortie, 15 fusil, 16 cartouches, 17 baril, 18 cle bleue,
19 cle jaune, 20 seringue, 21 fiole, 22 sphere, 23 armure bleue, 24 casque, 25 boite de balles, 26 boite de cartouches,
27 roquette, 28 caisse de roquettes, 29 cellule, 30 batterie, 31 sac a dos, 32 tronconneuse, 33 mitrailleuse,
34 lance-roquettes, 35 fusil a plasma, 36 canon BFG, 37 rage, 38 invulnerabilite, 39 invisibilite, 40 combinaison,
41 carte du niveau, 42 lunettes, 43 interrupteur de la sortie secrete, 44 colonne (decor)."""
NIVEAUX = []


def niveau(**k):
    NIVEAUX.append(k)


# ------------------------------------------------------------------------------------------- niveau 1 (dessine a la main)
niveau(nom="ACCUEIL", depart=(96, 64, 64), suivant=1, secret=None, stype={12: 1},
       secteurs=[('salle', 0, 160,
                   [(0, 0), (512, 0), (512, 48), (512, 112), (512, 160), (512, 224), (512, 384), (384, 384), (384, 288), (384, 256), (128, 256), (128, 288),
                    (128, 384), (0, 384)],
                   [[(240, 112), (240, 160), (288, 160), (288, 112)]]),
                  ('marche', 16, 160, [(128, 256), (384, 256), (384, 288), (128, 288)], []),
                  ('estrade', 32, 160, [(128, 288), (384, 288), (384, 384), (320, 384), (192, 384), (128, 384)], []),
                  ('fenetre', 64, 128, [(192, 384), (320, 384), (320, 400), (192, 400)], []),
                  ('cour', -32, 256, [(96, 400), (192, 400), (320, 400), (416, 400), (416, 640), (96, 640)], []),
                  ('porte', 0, 0, [(512, 160), (544, 160), (544, 224), (512, 224)], []),
                  ('couloir', 0, 128, [(544, 160), (672, 160), (768, 256), (768, 416), (704, 416), (704, 288), (640, 224), (544, 224)], []),
                  ('piliers', 0, 192, [(608, 416), (704, 416), (768, 416), (928, 416), (928, 704), (800, 704), (736, 704), (608, 704)],
                   [[(672, 512), (672, 544), (704, 544), (704, 512)], [(832, 512), (832, 544), (864, 544), (864, 512)],
                    [(672, 608), (672, 640), (704, 640), (704, 608)], [(832, 608), (832, 640), (864, 640), (864, 608)],
                    [(736, 544), (736, 608), (800, 608), (800, 544)]]),
                  ('bassin', -16, 192, [(736, 544), (800, 544), (800, 608), (736, 608)], []),
                  ('porte rouge', 0, 0, [(736, 704), (800, 704), (800, 720), (736, 720)], []),
                  ('sortie', 0, 128, [(704, 720), (736, 720), (800, 720), (832, 720), (832, 816), (704, 816)], []),
                  ('passage', 0, 0, [(512, 48), (528, 48), (528, 112), (512, 112)], []),
                  ('niche', 0, 96, [(528, 32), (592, 32), (592, 128), (528, 128), (528, 112), (528, 48)], [])],
       portes=[(5, 112, 0), (9, 120, 1), (11, 96, 2)],
       choses=[(1, 300, 336), (1, 176, 344), (1, 736, 360), (2, 896, 528), (2, 640, 656), (1, 768, 772), (10, 420, 60), (10, 600, 196), (10, 880, 680), (11, 48, 330), (11, 624, 440), (12, 560, 56), (13, 768, 576), (14, 768, 808), (15, 560, 104), (16, 736, 300), (16, 900, 440), (17, 240, 340), (17, 900, 484), (17, 648, 600), (17, 812, 750)])


# ------------------------------------------------------------------------------------------- niveaux 2 a 9 (dessines en cases)
import tuiles
P, B, R, J, S = (112, 0), (112, 3), (112, 1), (112, 4), (96, 2)       # portes : simple, bleue, rouge, jaune, passage secret


def cases(nom, plan, **k):
    NIVEAUX.append(tuiles.niveau(nom, plan, **k))


cases("ENTREPOTS", [
    "########################",
    "#AAAAAA#CCCCCCCC#EEEEEE#",
    "#AAAAAA#CCCCCCCC#EEEEEE#",
    "#AAAAAAbCC##CCCCdEEEEEE#",
    "#AAAAAAbCC##CCCCdEEEEEE#",
    "#AAAAAA#CCCCCCCC#EEFFEE#",
    "#AAAAAA#CCCCCCCC#EEFFEE#",
    "########CCCCCCCC#EEEEEE#",
    "#HHHHHHgCCCCCCCC####ii##",
    "#HHHHHHgCCCCCCCC#JJJJJJ#",
    "#HHHHHH##########JJJJJJ#",
    "#HHHHHH#LLLLLLLL#JJJJJJ#",
    "####ss##LLLLLLLLmJJJJJJ#",
    "#TTTTTT#LLLLLLLLmJJJJJJ#",
    "#TTTTTT#LLLLLLLL#JJJJJJ#",
    "########################"],
    secteurs=dict(A=(0, 128), b=(0, 0), C=(0, 160), d=(0, 0), E=(0, 128), F=(16, 128), i=(0, 0), J=(-16, 128), m=(0, 0), L=(0, 128),
                  g=(0, 0), H=(0, 112), s=(0, 0), T=(0, 96)),
    portes=dict(b=P, d=B, i=P, m=P, g=P, s=S), stype=dict(T=1), depart=(2, 2, 0), suivant=2,
    choses={1: "13,1 9,6 13,8 18,6 14,11", 2: "18,13 21,11", 3: "2,9 21,2 9,13", 10: "5,5 15,5 22,14", 11: "22,1", 12: "3,14",
            14: "8,13", 15: "19,5", 16: "20,6 17,10", 17: "13,6 14,6", 18: "2,10", 20: "8,9 15,14", 21: "5,11 1,8", 24: "5,13 6,14",
            32: "1,13", 45: "1,6 6,1"})

cases("CUVES", [
    "########################",
    "#AAAA####DDDDDDDDDD#####",
    "#AAAA####DDDDDDDDDD#GGG#",
    "#AAAAbCCCDDNNNNNNDD#GGG#",
    "#AAAAbCCCDDNNIINNDDfGGG#",
    "#AAAA####DDNNIINNDDfGGG#",
    "#####SSSsDDNNNNNNDD#GGG#",
    "#####SSSsDDDDDDDDDD#GGG#",
    "#####SSS#DDDDDDDDDD#hh##",
    "##########eee#######HHH#",
    "#MMMMMMMMMMMMM######HHH#",
    "#MMMMMMMMMMMMM######HHH#",
    "#MMMPPPPPPPMMM##########",
    "#MMMPPPPPPPMMM##########",
    "#MMMMMMMMMMMMM##########",
    "########################"],
    secteurs=dict(A=(0, 128), b=(0, 0), C=(0, 96), D=(0, 192), N=(-16, 192), I=(0, 192), f=(0, 0), G=(0, 128), h=(0, 0), H=(0, 128),
                  s=(0, 0), S=(0, 96), e=(0, 0), M=(0, 160), P=(-16, 160)),
    portes=dict(b=P, f=J, h=P, s=S, e=P), stype=dict(N=2, P=2, S=1), depart=(2, 3.5, 0), suivant=3, secret=8,
    choses={1: "10,1 17,2 6,10 3,14", 2: "9,8 21,11", 3: "18,7 22,6", 4: "21,4 2,11 11,14", 10: "1,1 13,10", 11: "20,2", 12: "1,10",
            14: "22,10", 17: "16,6 11,3", 19: "13,4", 20: "12,10", 21: "12,6 15,3", 22: "7,8", 25: "1,14", 26: "22,2", 33: "12,14",
            40: "9,2", 43: "5,7"})

cases("ARCHIVES", [
    "#######################",
    "#AAAAAA#CCCCCCCCCCCCCC#",
    "#AAAAAA#CCCCCCCCCCCCCC#",
    "#AAAAAA#CC####CC####CC#",
    "#AAAAAAbCCCCCCCCCCCCCC#",
    "#AAAAAAbCCCCCCCCCCCCCC#",
    "#AAAAAA#CC####CC####CC#",
    "#AAAAAA#CCCCCCCCCCCCCC#",
    "#AAAAAA#CCCCCCCCCCCCCC#",
    "####dd#############ee##",
    "#DDDDDD#FFFFFFFF##EEEE#",
    "#DDDDDD#FFFFFFFF##EEEE#",
    "#DDDDDDgFFKKKKFF##EEEE#",
    "#DDDDDDgFFKKKKFF##EEEE#",
    "#DDDDDD#FFFFFFFF##EEEE#",
    "####hh##FFFFFFFF#######",
    "#HHHHHH####jj##########",
    "#HHHHHH#JJJJJJJJ#######",
    "#HHHHHH#JJJJJJJJ#######",
    "#######################"],
    secteurs=dict(A=(0, 128), b=(0, 0), C=(0, 176), d=(0, 0), D=(0, 128), g=(0, 0), F=(0, 160), K=(24, 160), e=(0, 0), E=(0, 112),
                  h=(0, 0), H=(0, 128), j=(0, 0), J=(0, 128)),
    portes=dict(b=P, d=P, g=R, e=P, h=P, j=B), depart=(2, 2, 0), suivant=4,
    choses={1: "9,1 21,8", 2: "2,11 5,13 14,11 14,18", 3: "14,4 15,7 9,10 15,14", 4: "4,17 10,17", 5: "20,5 19,12 20,13",
            10: "8,8", 11: "18,14 8,18", 12: "6,18", 13: "21,14", 14: "15,17", 16: "21,1", 17: "1,10", 18: "1,18", 21: "14,1 15,1",
            25: "1,14", 27: "12,13", 28: "8,15", 34: "11,12", 44: "1,8 6,1"})

cases("RESERVOIRS", [
    "########################",
    "#AAAA#WWWWWWWWWWWW#EEEE#",
    "#AAAAbWWWWWWWWWWWWcEEEE#",
    "#AAAAbWWWWWWWWWWWWcEEEE#",
    "#AAAA#OOOOOWWPPPPP#EEEE#",
    "######OOOOOWWPPPPP##ee##",
    "#SSSS#OOOOOWWPPPPP#GGGG#",
    "#SSSSsOOOOOWWPPPPP#GGGG#",
    "#SSSSsOOOOOWWPPPPP#GGGG#",
    "######OOOOOWWPPPPP#GGGG#",
    "###########dd######hh###",
    "#########DDDD#####HHHH##",
    "#########DDDD#####HHHH##",
    "#########DDDD#####HHHH##",
    "########################"],
    secteurs=dict(A=(0, 128), b=(0, 0), W=(0, 192), O=(-16, 192), P=(-16, 192), c=(0, 0), E=(0, 128), e=(0, 0), G=(0, 128),
                  h=(0, 0), H=(0, 128), d=(0, 0), D=(0, 112), s=(0, 0), S=(0, 96)),
    portes=dict(b=P, c=P, e=P, h=J, d=P, s=S), stype=dict(O=2, P=2, S=1), depart=(2, 2, 0), suivant=5,
    choses={1: "11,8", 2: "12,6 11,11 20,13 21,11", 3: "10,1 15,3 10,12", 4: "20,2 22,3", 5: "20,7 21,8", 10: "19,4", 11: "22,1",
            14: "18,12", 19: "9,13", 20: "1,4", 21: "7,6 8,8", 22: "1,6", 24: "16,5 14,9", 25: "22,9", 26: "15,7", 27: "19,6",
            29: "4,8", 31: "12,13", 38: "1,8", 39: "9,5", 40: "6,1"})

cases("ATELIERS", [
    "######################",
    "####TTTtNNNNNN########",
    "####TTTtNNNNNN########",
    "####TTT#NNNNNN########",
    "#########nn###########",
    "#WWWWW#CCCCCC#EEEEEEE#",
    "#WWWWW#CCCCCC#EEEEEEE#",
    "#WWWWWwCCPPCCeEEE##EE#",
    "#WWWWWwCCPPCCeEEE##EE#",
    "#WWWWW#CCCCCC#EEEEEEE#",
    "#WWWWW#CCCCCC#EEEEEEE#",
    "#########ss######xx###",
    "########SSSSSS##XXXX##",
    "########SSSSSS##XXXX##",
    "########SSSSSS##XXXX##",
    "######################"],
    secteurs=dict(C=(0, 160), P=(16, 160), n=(0, 0), N=(0, 128), t=(0, 0), T=(0, 96), w=(0, 0), W=(0, 128), e=(0, 0), E=(0, 144),
                  s=(0, 0), S=(0, 112), x=(0, 0), X=(0, 128)),
    portes=dict(n=R, t=S, w=P, e=B, s=P, x=P), stype=dict(T=1), depart=(8, 9, 64), suivant=6,
    choses={2: "9,1 12,2 17,14 18,12", 3: "1,10 16,5 16,10", 4: "2,6 4,9 15,6 19,9", 5: "13,3 9,13 12,12", 10: "12,5", 11: "3,10",
            13: "1,5", 14: "19,13", 17: "16,7 19,6", 18: "13,1", 20: "10,14", 23: "4,2", 25: "8,14", 26: "5,5", 28: "13,14",
            29: "10,3 11,1", 30: "5,1", 35: "8,1", 37: "9,7", 42: "6,3", 45: "7,5 12,10"})

cases("GALERIES", [
    "########################",
    "#AAAAAAAAAAAAAAAAAAAAAA#",
    "#AAAAAAAAAAAAAAAAAAAAAA#",
    "#AA#########bb######AAA#",
    "#AA#CCCCCCCCCCCCCCC#AAA#",
    "#AA#CCCCCCCCCCCCCCC#AAA#",
    "#AA#CCC#########CCC#AAA#",
    "#AA#CCC#KKKKKKK#CCC#AAA#",
    "#AA#CCC#KKKKKKK#CCC#AAA#",
    "#AA#CCC####kk###CCC#AAA#",
    "#AA#CCCCCCCCCCCCCCC#AAA#",
    "#AA#CCCCCCCCCCCCCCC#AAA#",
    "#AA######dd#########ee##",
    "#AA#DDDDDDDDDDsSS#EEEEE#",
    "#AA#DDDDDDDDDDsSS#EEEEE#",
    "#AAfDDDDDDDDDD#SS#EEEEE#",
    "#AAfDDDDDDDDDD##########",
    "########################"],
    secteurs=dict(A=(0, 128), b=(0, 0), C=(0, 144), k=(0, 0), K=(0, 112), d=(0, 0), D=(0, 128), f=(0, 0), e=(0, 0), E=(0, 128),
                  s=(0, 0), S=(0, 96)),
    portes=dict(b=P, k=J, d=P, f=B, e=R, s=S), stype=dict(S=1), depart=(1.5, 14.5, 64), suivant=7,
    choses={1: "1,8 10,1", 2: "5,2 21,10 8,14 11,15 19,14", 3: "16,2 21,6 9,8 13,7", 4: "5,8 17,7 9,13 21,13", 5: "10,10 12,5",
            10: "2,12", 11: "4,4", 12: "14,8", 13: "11,7", 14: "22,15", 17: "6,14", 18: "18,11", 19: "13,16", 22: "16,15",
            25: "4,13", 26: "18,4", 27: "12,13", 30: "15,15", 37: "15,14", 39: "21,4", 41: "22,1", 44: "22,3 22,7"})

cases("LE PUITS", [
    "######################",
    "#SSSsAAAAAAAAAAAA#####",
    "#SSSsAAAAAAAAAAAA#####",
    "#########aa###########",
    "#BBBB#CCCCCCCCCC#DDDD#",
    "#BBBB#CCCCCCCCCC#DDDD#",
    "#BBBBbCC##CC##CCdDDDD#",
    "#BBBBbCC##CC##CCdDDDD#",
    "#BBBB#CCCCPPCCCC#DDDD#",
    "#BBBB#CCCCPPCCCC#DDDD#",
    "######CC##CC##CC######",
    "######CC##CC##CC######",
    "######CCCCCCCCCC######",
    "######CCCCCCCCCC######",
    "#########ee###########",
    "########EEEE##########",
    "########EEEE##########",
    "######################"],
    secteurs=dict(A=(0, 128), s=(0, 0), S=(0, 96), a=(0, 0), C=(0, 224), P=(-24, 224), b=(0, 0), B=(0, 144), d=(0, 0), D=(0, 144),
                  e=(0, 0), E=(0, 128)),
    portes=dict(s=S, a=P, b=P, d=B, e=R), stype=dict(S=1, P=2), depart=(9.5, 1.5, 192), suivant=None,
    choses={2: "6,9 15,8", 4: "7,5 14,12", 5: "8,12 13,5", 6: "2,6 19,7", 11: "6,1 10,13", 12: "15,1", 13: "20,9", 14: "8,16",
            17: "10,8 11,9", 18: "1,9", 20: "11,4", 22: "1,1", 25: "5,2", 26: "1,4", 27: "6,13 15,13 6,4 15,4", 28: "16,2 20,4",
            29: "9,13 12,4", 30: "3,2 12,2"})

cases("LA SOUTE", [
    "####################",
    "#AAAA#CCCCCCCC#EEEE#",
    "#AAAA#CCCCCCCC#EEEE#",
    "#AAAAbCCGGGGCCcEEEE#",
    "#AAAAbCCGGGGCCcEEEE#",
    "#AAAA#CCCCCCCC#EEEE#",
    "#AAAA#CCCCCCCC#EEEE#",
    "######CCCCCCCC######",
    "########dd##########",
    "#####DDDDDDDD#######",
    "#####DDDDDDDD#######",
    "#####DDDDDDDD#######",
    "####################"],
    secteurs=dict(A=(0, 128), b=(0, 0), C=(0, 176), G=(24, 176), c=(0, 0), E=(0, 128), d=(0, 0), D=(0, 112)),
    portes=dict(b=P, c=P, d=P), depart=(2, 3.5, 0), suivant=3,
    choses={2: "6,10 11,10", 3: "8,11", 4: "7,1 12,6 7,6", 5: "12,1 9,6", 6: "17,3", 11: "9,9", 14: "18,5", 22: "18,1", 23: "5,9",
            25: "1,1", 26: "1,6", 28: "12,11", 29: "12,9", 30: "10,4 5,11", 36: "9,3"})
