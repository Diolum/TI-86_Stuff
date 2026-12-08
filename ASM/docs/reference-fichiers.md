# Référence : fichiers `.86p`, `.86s`, `.86g`

[Sommaire](../README.md) | [Précédent : assembleur](reference-assembleur.md)

Les logiciels de transfert et les émulateurs échangent les variables de la TI-86 dans des fichiers d'un format commun. L'extension dit ce que le fichier contient, mais le format est le même pour toutes.

| Extension | Contenu | Extension | Contenu |
|---|---|---|---|
| `.86p` | programme | `.86l` | liste |
| `.86s` | chaîne | `.86m` | matrice |
| `.86g` | groupe : plusieurs variables | `.86i` | image |
| `.86n` | nombre réel | `.86e` | équation |

`asm86.py` écrit les `.86p` et les `.86s` ; `ti86file.py` les lit, les regroupe et les démonte.

## L'outil `ti86file.py`

```
python3 tools/ti86file.py info examples/bin/BONJOUR.86p
```

```
examples/bin/BONJOUR.86p : 1 variable(s), somme de controle juste, commentaire « Fichier cree par ti86file »
    BONJOUR   programme assembleur       42 octets
```

| Commande | Effet |
|---|---|
| `info fichier...` | liste les variables de chaque fichier et contrôle sa somme |
| `paquet code.bin -n NOM` | met des octets bruts dans un programme assembleur `NOM.86p` |
| `paquet table.bin -n NOM --chaine` | met des octets bruts dans une chaîne `NOM.86s` |
| `groupe -o tout.86g a.86p b.86s` | réunit plusieurs fichiers en un seul, à envoyer d'un coup |
| `extraire fichier` | écrit le contenu de chaque variable dans `NOM.bin` ; `-d dossier` choisit où |

`paquet` sert à emballer un code produit par un autre assembleur. `groupe` sert à distribuer un programme avec ses données : le destinataire n'a qu'un fichier à envoyer.

`extraire` rend le contenu d'un programme avec ses deux octets de tête `8Eh 28h`.

## Le format

Un fichier est fait d'un en-tête de 55 octets, des variables, puis d'une somme de contrôle. Les nombres de 16 bits sont rangés poids faible d'abord.

### L'en-tête

| Position | Taille | Contenu |
|---|---|---|
| 0 | 8 | le texte `**TI86**` |
| 8 | 3 | `1Ah 0Ah 00h` |
| 11 | 42 | un commentaire libre, complété par des zéros |
| 53 | 2 | la taille de tout ce qui suit, somme de contrôle exclue |

### Chaque variable

| Taille | Contenu |
|---|---|
| 2 | `000Ch` : la taille des 12 octets qui suivent |
| 2 | la taille des données |
| 1 | le type ([chapitre 7](07-variables.md)) |
| 1 | la longueur du nom |
| 8 | le nom, complété par des espaces |
| 2 | la taille des données, une seconde fois |
| n | les données, telles qu'elles sont en mémoire |

Pour un programme ou une chaîne, les données commencent elles-mêmes par leur longueur sur 2 octets. Pour un programme assembleur, viennent ensuite `8Eh 28h`, puis le code.

### La somme de contrôle

Les deux derniers octets du fichier : l'addition de tous les octets des variables (tout ce qui suit l'en-tête de 55 octets), gardée sur 16 bits.

### Un exemple octet par octet

`BONJOUR.86p`, 115 octets :

```
0000  2A 2A 54 49 38 36 2A 2A 1A 0A 00                   **TI86**, puis 1A 0A 00
000B  46 69 63 68 69 65 72 20 63 72 65 65 ...            le commentaire, 42 octets
0035  3A 00                                              58 octets de variables
0037  0C 00                                              12 octets d'en-tete de variable
0039  2A 00                                              42 octets de donnees
003B  12                                                 type : programme
003C  07                                                 nom de 7 caracteres
003D  42 4F 4E 4A 4F 55 52 20                            « BONJOUR », plus une espace
0045  2A 00                                              42 octets de donnees, de nouveau
0047  28 00                                              le programme fait 40 octets
0049  8E 28                                              marque de programme assembleur
004B  CD 82 4A CD 95 4A 21 5E D7 ...                     le code, 38 octets
0071  D1 13                                              somme de controle
```

## Depuis un script

```
import sys
sys.path.insert(0, 'tools')
import ti86file

code = open('code.bin', 'rb').read()
niveaux = open('niveaux.bin', 'rb').read()
ti86file.write('JEU.86g', [ti86file.program('JEU', code), ti86file.string('JEUNIV', niveaux)])

commentaire, variables, somme_juste = ti86file.read('JEU.86g')
for type_, nom, donnees in variables:
    print(nom, type_, len(donnees))
```

| Fonction | Rôle |
|---|---|
| `program(nom, code)` | une variable programme assembleur : ajoute `8Eh 28h` devant le code |
| `string(nom, octets)` | une variable chaîne |
| `var(type, nom, contenu)` | une variable d'un autre type à longueur variable |
| `write(fichier, variables, commentaire)` | écrit le fichier |
| `read(fichier)` | rend le commentaire, la liste des variables et l'état de la somme |

## Ce qui a été vérifié

Les fichiers écrits par ces outils ont été chargés dans l'émulateur du dépôt par son câble link, programmes et chaînes. `ti86file.py` relit sans erreur des fichiers d'exemple distribués par Texas Instruments. Les extensions autres que `.86p`, `.86s` et `.86g` sont citées d'après ces fichiers.

---
[Sommaire](../README.md) | [Précédent : assembleur](reference-assembleur.md)
