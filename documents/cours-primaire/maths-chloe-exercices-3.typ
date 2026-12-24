#import "@local/cours-primaire:0.1.0": *
#import "@preview/cetz:0.3.4"

#show: set-page

#header(
  classe: "cm2",
  matiere: "Mathématiques",
  titre: "Conversions & Géométrie",
  nom: "Chloé",
  date: "24/12/2026"
)

#v(gap)

// --- PARTIE 1 : CONVERSIONS (AVEC ET SANS TABLEAU) ---

#exercice[
  Convertis les mesures suivantes dans l'unité demandée (tu peux t'aider du tableau mentalement ou au brouillon).

  #table(
    columns: (1.5fr, 1.5fr),
    inset: 8pt,
    align: (left + horizon, left + horizon),
    [*Longueurs & Masses*], [*Contenances & Décimaux*],
    [$4,5" km" =$ #input(length: 55pt)[] $"m"$], [$2,8" L" =$ #input(length: 55pt)[] $"cL"$],
    [$750" g" =$ #input(length: 55pt)[] $"kg"$], [$45" mL" =$ #input(length: 55pt)[] $"dL"$],
    [$12,4" m" =$ #input(length: 55pt)[] $"cm"$], [$0,65" hL" =$ #input(length: 55pt)[] $"L"$],
    [$380" mm" =$ #input(length: 55pt)[] $"m"$], [$1\,500" daL" =$ #input(length: 55pt)[] $"kL"$],
    [$0,09" kg" =$ #input(length: 55pt)[] $"g"$], [$3,04" g" =$ #input(length: 55pt)[] $"mg"$],
  )

  #correction[
    - $4,5" km" = 4\,500" m"$ | $2,8" L" = 280" cL"$
    - $750" g" = 0,75" kg"$ | $45" mL" = 0,45" dL"$
    - $12,4" m" = 1\,240" cm"$ | $0,65" hL" = 65" L"$
    - $380" mm" = 0,38" m"$ | $1\,500" daL" = 15" kL"$
    - $0,09" kg" = 90" g"$ | $3,04" g" = 3\,040" mg"$
  ]
]

#v(4cm)

#exercice[
  Convertis dans la *même unité* puis calcule le résultat.

  + $2,5" m" + 45" cm" + 120" mm" =$ #input(length: 65pt)[] $"cm"$
  + $1,2" kg" + 350" g" =$ #input(length: 65pt)[] $"g"$
  + $3,4" km" - 850" m" =$ #input(length: 65pt)[] $"m"$
  + $0,5" L" + 25" cL" + 150" mL" =$ #input(length: 65pt)[] $"cL"$
  + Compare avec $<$, $>$ ou $=$ :
    - $4,05" km"$ #input(length: 25pt)[] $4\,500" m"$
    - $0,8" g"$ #input(length: 25pt)[] $800" mg"$

  #correction[
    + $250 + 45 + 12 = $ *$307" cm"$*
    + $1\,200 + 350 = $ *$1\,550" g"$*
    + $3\,400 - 850 = $ *$2\,550" m"$*
    + $50 + 25 + 15 = $ *$90" cL"$*
    + $4,05" km" = 4\,050" m"$ *$<$* $4\,500" m"$ et $0,8" g" = 800" mg"$ *$=$* $800" mg"$
  ]
]

#v(gap)

// --- PARTIE 2 : ANGLES ET TRIANGLES ---

#exercice[
  Observe chaque figure et indique s'il s'agit d'un angle *aigu*, *droit* ou *obtus*, puis nomme le type de triangle.

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 10pt,
    align: center + horizon,
    [
      #cetz.canvas(length: 0.65cm, {
        import cetz.draw: *
        line((0, 0), (2.2, 0), stroke: 1.2pt)
        line((0, 0), (-0.8, 1.8), stroke: 1.2pt)
        arc((0.7, 0), start: 0deg, stop: 114deg, radius: 0.7, stroke: (paint: red, thickness: 1pt))
      })
      Angle : #input(length: 60pt)[]
    ],
    [
      #cetz.canvas(length: 0.65cm, {
        import cetz.draw: *
        line((0, 0), (2.2, 0), (1.1, 1.9), close: true, stroke: 1.2pt)
        line((0.45, 0.95), (0.65, 0.85), stroke: 1pt)
        line((1.75, 0.95), (1.55, 0.85), stroke: 1pt)
        line((1.1, -0.12), (1.1, 0.12), stroke: 1pt)
      })
      Triangle : #input(length: 65pt)[]
    ],
    [
      #cetz.canvas(length: 0.65cm, {
        import cetz.draw: *
        line((0, 0), (2.4, 0), (0, 1.8), close: true, stroke: 1.2pt)
        rect((0, 0), (0.35, 0.35), fill: luma(220), stroke: 0.8pt)
      })
      Triangle : #input(length: 65pt)[]
    ],
  )

  #correction[
    - Angle : *obtus* (supérieur à $90°$)
    - 1er triangle : *équilatéral* (3 côtés égaux)
    - 2e triangle : *rectangle* (1 angle droit)
  ]
]

#exercice[
  Rappelle-toi : la somme des 3 angles d'un triangle vaut toujours *$180°$*. Calcule l'angle manquant sans rapporteur !

  + Dans un triangle $A B C$, l'angle $hat(A) = 55°$ et l'angle $hat(B) = 75°$. \
    #input()[Combien mesure $hat(C)$ :]
  + Un triangle $D E F$ est *rectangle* en $D$ ($hat(D) = 90°$) et $hat(E) = 32°$. \
    #input()[Combien mesure $hat(F)$ :]
  + Un triangle $G H I$ est *isocèle* en $G$. L'angle au sommet $hat(G) = 40°$. \
    #input()[Combien mesurent les deux angles à la base $hat(H)$ et $hat(I)$ :]

  #correction[
    + $180 - (55 + 75) = 180 - 130 =$ *$50°$*
    + $180 - (90 + 32) = 180 - 122 =$ *$58°$* (ou directement $90 - 32 = 58°$)
    + $180 - 40 = 140°$ à partager en 2 angles égaux : $140 div 2 =$ *$70°$* chacun.
  ]
]

#v(gap)

// --- PARTIE 3 : PÉRIMÈTRES ET AIRES ---

#exercice[
  Calcule le *périmètre ($P$)* et l'*aire ($A$)* des figures suivantes. Attention aux unités !

  + Un *rectangle* de longueur $L = 8" cm"$ et de largeur $l = 4,5" cm"$.
    - Périmètre : $P =$ #input(length: 70pt)[] | Aire : $A =$ #input(length: 70pt)[]
  + Un *triangle* de base $b = 10" cm"$, de hauteur $h = 6" cm"$ et dont les deux autres côtés mesurent $8" cm"$ et $7" cm"$.
    - Périmètre : $P =$ #input(length: 70pt)[] | Aire : $A =$ #input(length: 70pt)[]
  + Un *cercle / disque* de rayon $r = 5" cm"$ (on prendra $pi approx 3,14$).
    - Périmètre : $P =$ #input(length: 70pt)[] | Aire : $A =$ #input(length: 70pt)[]
  + *Défi CM2+ :* Un rectangle a une longueur de $L = 1,2" m"$ et une largeur de $l = 50" cm"$. Donne son périmètre et son aire en *centimètres*.
    - Périmètre : $P =$ #input(length: 70pt)[] | Aire : $A =$ #input(length: 70pt)[]

  #correction[
    + Rectangle : $P = 2 times (8 + 4,5) =$ *$25" cm"$* | $A = 8 times 4,5 =$ *$36" cm"^2$*
    + Triangle : $P = 10 + 8 + 7 =$ *$25" cm"$* | $A = (10 times 6) div 2 =$ *$30" cm"^2$*
    + Disque : $P = 2 times 5 times 3,14 =$ *$31,4" cm"$* | $A = 3,14 times 5 times 5 =$ *$78,5" cm"^2$*
    + Défi : on convertit $L = 1,2" m" = 120" cm"$.
      - $P = 2 times (120 + 50) =$ *$340" cm"$*
      - $A = 120 times 50 =$ *$6\,000" cm"^2$*
  ]
]

#afficher-correction()
