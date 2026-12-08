# Référence : caractères

[Sommaire](../README.md) | [Précédent : touches](reference-touches.md) | [Suivant : bibliothèque](reference-bibliotheque.md)

La TI-86 a son propre jeu de 256 caractères. Les codes de `20h` à `7Eh` sont ceux de l'ASCII ; les autres portent les symboles mathématiques, les lettres accentuées et les lettres grecques.

## Les 256 codes

Chaque ligne commence par le chiffre de gauche du code ; les seize caractères qui suivent sont les codes `x0h` à `xFh`, dans l'ordre. Le `A` majuscule, par exemple, est le deuxième caractère de la ligne `40:` : code `41h`.

![codes 00h à 7Fh](img/caracteres_00_7F.png)

![codes 80h à FFh](img/caracteres_80_FF.png)

Les deux images sont des captures de la grande police. La petite police dessine les mêmes codes, avec une largeur propre à chaque caractère.

## Dans un source

`asm86.py` convertit lui-même les caractères les plus courants, tapés tels quels dans un texte entre guillemets ou dans une constante `'c'` :

```
titre:  db "Réglages",0
angle:  db "θ=π/2",0
range:  db "X→Y",0
```

| Famille | Caractères reconnus |
|---|---|
| lettres accentuées | `Á À Â Ä á à â ä É È Ê Ë é è ê ë Í Ì Î Ï í ì î ï Ó Ò Ô Ö ó ò ô ö Ú Ù Û Ü ú ù û ü Ç ç Ñ ñ` |
| lettres grecques | `α β γ Δ δ ε θ λ μ π ρ Σ σ τ φ Ω` |
| signes | `→ ≤ ≠ ≥ √ ° ² ³ ∫ × ↑ ↓ ∠ … ¿ ¡` |
| indices | `₀ ₁ ₂ ₃ ₄ ₅ ₆ ₇ ₈ ₉` |

Le source peut être enregistré en UTF-8 ou en Windows-1252. Un caractère que l'assembleur ne connaît pas est refusé avec un message : il se donne alors par son code ou par son nom, séparé du texte par des virgules.

```
moyenne: db LxMean,"=",0                         ; le x surmonté d'une barre, code CBh
```

## Deux codes particuliers

- `00h` termine les textes de `_puts` et de `_vputs` : il ne peut pas figurer dans un texte.
- `D6h` (`Lenter`) est la fin de ligne des programmes de la calculatrice. L'écran le montre comme un deux-points.

## Les noms

Noms donnés par Texas Instruments aux codes hors de l'ASCII. Les chiffres et les lettres ont aussi les leurs (`L0` à `L9`, `LcapA` à `LcapZ`, `La` à `Lz`), rarement utiles puisqu'ils s'écrivent entre guillemets.

### Symboles de `01h` à `1Fh`

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `01h` | `Lbinary` | `02h` | `Loctal` | `03h` | `Ldecimal` |
| `04h` | `Lhexadecimal` | `05h` | `Lconvert` | `06h` | `LsqUp` |
| `07h` | `LsqDown` | `08h` | `Lintegral` | `09h` | `Lcross` |
| `0Ah` | `LhexA` | `0Bh` | `LhexB` | `0Ch` | `LhexC` |
| `0Dh` | `LhexD` | `0Eh` | `LhexE` | `0Fh` | `LhexF` |
| `10h` | `Lroot` | `11h` | `Linverse` | `12h` | `Lsquare` |
| `13h` | `Langle` | `14h` | `Ldegree` | `15h` | `Lradian` |
| `16h` | `Ltranspose` | `17h` | `LLE` | `18h` | `LNE` |
| `19h` | `LGE` | `1Ah` | `Lneg` | `1Bh` | `Lexponent` |
| `1Ch` | `Lstore` | `1Dh` | `Lten` | `1Eh` | `LupArrow` |
| `1Fh` | `LdownArrow` |  |  |  |  |

### Ponctuation et signes de l'ASCII

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `20h` | `Lspace` | `21h` | `Lexclam` | `22h` | `Lquote` |
| `23h` | `Lpound` | `24h` | `Ldollar` | `25h` | `Lpercent` |
| `26h` | `Lampersand` | `27h` | `Lapostrophe` | `28h` | `LlParen` |
| `29h` | `LrParen` | `2Ah` | `Lasterisk` | `2Bh` | `LplusSign` |
| `2Ch` | `Lcomma` | `2Dh` | `Ldash` | `2Eh` | `Lperiod` |
| `2Fh` | `Lslash` | `3Ah` | `Lcolon` | `3Bh` | `Lsemicolon` |
| `3Ch` | `LLT` | `3Dh` | `LEQ` | `3Eh` | `LGT` |
| `3Fh` | `Lquestion` | `40h` | `LatSign` | `5Bh` | `LlBrack` |
| `5Ch` | `Lbackslash` | `5Dh` | `LrBrack` | `5Eh` | `Lcaret` |
| `5Fh` | `Lunderscore` | `60h` | `Lbackquote` | `7Bh` | `LlBrace` |
| `7Ch` | `Lbar` | `7Dh` | `LrBrace` | `7Eh` | `Ltilde` |
| `7Fh` | `LinvEQ` |  |  |  |  |

### Indices

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `80h` | `Lsub0` | `81h` | `Lsub1` | `82h` | `Lsub2` |
| `83h` | `Lsub3` | `84h` | `Lsub4` | `85h` | `Lsub5` |
| `86h` | `Lsub6` | `87h` | `Lsub7` | `88h` | `Lsub8` |
| `89h` | `Lsub9` |  |  |  |  |

### Lettres accentuées

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `8Ah` | `LcapAAcute` | `8Bh` | `LcapAGrave` | `8Ch` | `LcapACaret` |
| `8Dh` | `LcapADier` | `8Eh` | `LaAcute` | `8Fh` | `LaGrave` |
| `90h` | `LaCaret` | `91h` | `LaDier` | `92h` | `LcapEAcute` |
| `93h` | `LcapEGrave` | `94h` | `LcapECaret` | `95h` | `LcapEDier` |
| `96h` | `LeAcute` | `97h` | `LeGrave` | `98h` | `LeCaret` |
| `99h` | `LeDier` | `9Ah` | `LcapIAcute` | `9Bh` | `LcapIGrave` |
| `9Ch` | `LcapICaret` | `9Dh` | `LcapIDier` | `9Eh` | `LiAcute` |
| `9Fh` | `LiGrave` | `A0h` | `LiCaret` | `A1h` | `LiDier` |
| `A2h` | `LcapOAcute` | `A3h` | `LcapOGrave` | `A4h` | `LcapOCaret` |
| `A5h` | `LcapODier` | `A6h` | `LoAcute` | `A7h` | `LoGrave` |
| `A8h` | `LoCaret` | `A9h` | `LoDier` | `AAh` | `LcapUAcute` |
| `ABh` | `LcapUGrave` | `ACh` | `LcapUCaret` | `ADh` | `LcapUDier` |
| `AEh` | `LuAcute` | `AFh` | `LuGrave` | `B0h` | `LuCaret` |
| `B1h` | `LuDier` | `B2h` | `LcapCCed` | `B3h` | `LcCed` |
| `B4h` | `LcapNTilde` | `B5h` | `LnTilde` | `B6h` | `Laccent` |
| `B7h` | `Lgrave` | `B8h` | `Ldieresis` | `B9h` | `LquesDown` |
| `BAh` | `LexclamDown` |  |  |  |  |

### Lettres grecques

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `BBh` | `Lalpha` | `BCh` | `Lbeta` | `BDh` | `Lgamma` |
| `BEh` | `LcapDelta` | `BFh` | `Ldelta` | `C0h` | `Lepsilon` |
| `C1h` | `Ltheta` | `C2h` | `Llambda` | `C3h` | `Lmu` |
| `C4h` | `Lpi` | `C5h` | `Lrho` | `C6h` | `LcapSigma` |
| `C7h` | `Lsigma` | `C8h` | `Ltau` | `C9h` | `Lphi` |
| `CAh` | `LcapOmega` |  |  |  |  |

### Autres symboles

| Code | Nom | Code | Nom | Code | Nom |
|---|---|---|---|---|---|
| `CBh` | `LxMean` | `CCh` | `LyMean` | `CDh` | `LsupX` |
| `CEh` | `Lellipsis` | `CFh` | `Lleft` | `D0h` | `Lblock` |
| `D1h` | `Lper` | `D2h` | `Lhyphen` | `D3h` | `Larea` |
| `D4h` | `Ltemp` | `D5h` | `Lcube` | `D6h` | `Lenter` |
| `D7h` | `LblockArrow` |  |  |  |  |

Les codes au-delà de `D7h` n'ont pas de nom dans les fichiers de Texas Instruments : la seconde image les montre.

---
[Sommaire](../README.md) | [Précédent : touches](reference-touches.md) | [Suivant : bibliothèque](reference-bibliotheque.md)
