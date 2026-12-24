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

== Conversions : avec le tableau

Les unités de longueur ($m$), de masse ($g$) et de contenance ($L$) fonctionnent selon un système *décimal* : chaque colonne est 10 fois plus grande que celle à sa droite. On place toujours le *chiffre des unités* dans la colonne de l'unité de départ.

#table(
  columns: 7,
  fill: (x, y) => if y == 0 { luma(220) },
  align: center,
  [*km / kg / kL*], [*hm / hg / hL*], [*dam / dag / daL*], [*m / g / L*], [*dm / dg / dL*], [*cm / cg / cL*], [*mm / mg / mL*],
  [kilo- (× 1 000)], [hecto- (× 100)], [déca- (× 10)], [*Unité*], [déci- (÷ 10)], [centi- (÷ 100)], [milli- (÷ 1 000)],
  [0,], [0], [4], [5], [], [], [],
  [], [], [], [3], [2], [0], [0],
)

*Exemples :*
- $45" m" = 0,045" km"$ (on ajoute des zéros et on place la virgule dans la colonne *km*).
- $3,2" m" = 3\,200" mm"$ (on décale la virgule jusqu'à la colonne *mm* et on complète par des zéros).

== Conversions : sans le tableau

Pour convertir rapidement sans tableau, on compte le nombre de rangs d'écart
entre les deux unités et on multiplie ou divise par $10$, $100$, $1\,000$, ...

*Exemples :*
- $45" mm" = 4,5" cm"$
- $3,2" km" = 3\,200" m"$

== Géométrie

=== Angle

Un angle se mesure en *degrés ($°$)* ou en *radiant* (programme lycée).

#table(
  columns: (auto, 1fr, auto),
  inset: 7pt,
  align: (left + horizon, left + horizon, center + horizon),
  table.header([*Angle*], [*Mesure et propriété*], [*Illustration*]),

  [*Aigu*], [Mesure *moins de $90°$*.], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      // Deux demi-droites formant un angle de 45°
      line((0, 0), (2.2, 0), stroke: 1.3pt)
      line((0, 0), (1.55, 1.55), stroke: 1.3pt)
      // Arc de l'angle
      arc((0.8, 0), start: 0deg, stop: 45deg, radius: 0.8, stroke: (paint: red, thickness: 1.1pt))
      content((1.45, 0.35), text(size: 8pt, fill: red)[$< 90°$])
    })
  ],

  [*Droit*], [Mesure *exactement $90°$*.], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      // Deux demi-droites perpendiculaires
      line((0, 0), (2.2, 0), stroke: 1.3pt)
      line((0, 0), (0, 1.8), stroke: 1.3pt)
      // Codage angle droit
      rect((0, 0), (0.4, 0.4), fill: luma(220), stroke: (paint: red, thickness: 1pt))
      content((0.95, 0.5), text(size: 8pt, fill: red)[$= 90°$])
    })
  ],

  [*Obtus*], [Mesure *plus de $90°$* et *moins de $180°$*.], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      // Deux demi-droites formant un angle de 130°
      line((0, 0), (2.0, 0), stroke: 1.3pt)
      line((0, 0), (-1.15, 1.38), stroke: 1.3pt)
      // Arc de l'angle
      arc((0.7, 0), start: 0deg, stop: 130deg, radius: 0.7, stroke: (paint: red, thickness: 1.1pt))
      content((0.2, 0.95), text(size: 8pt, fill: red)[$> 90°$])
    })
  ],
)

=== Triangle

Un triangle possède 3 côtés et 3 angles. La somme des trois angles d'un triangle est toujours égale à *$180°$*.

#table(
  columns: (auto, 1fr, auto),
  inset: 7pt,
  align: (left + horizon, left + horizon, center + horizon),
  table.header([*Triangle*], [*Propriétés des côtés*], [*Illustration*]),

  [*Isocèle*], [2 côtés de même longueur (et 2 angles à la base égaux).], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      line((0, 0), (2.4, 0), (1.2, 2.2), close: true, stroke: 1.2pt)
      // Codage côtés égaux
      line((0.5, 1.15), (0.7, 1.05), stroke: 1pt)
      line((1.9, 1.15), (1.7, 1.05), stroke: 1pt)
    })
  ],
  [*Équilatéral*], [3 côtés de même longueur (et 3 angles de $60°$).], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      line((0, 0), (2.4, 0), (1.2, 2.08), close: true, stroke: 1.2pt)
      // Codage 3 côtés égaux
      line((0.5, 1.08), (0.7, 0.98), stroke: 1pt)
      line((1.9, 1.08), (1.7, 0.98), stroke: 1pt)
      line((1.2, -0.12), (1.2, 0.12), stroke: 1pt)
    })
  ],
  [*Rectangle*], [2 côtés perpendiculaires (un angle droit de $90°$).], [
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *
      line((0, 0), (2.6, 0), (0, 2), close: true, stroke: 1.2pt)
      // Codage angle droit
      rect((0, 0), (0.35, 0.35), fill: luma(200), stroke: 0.8pt)
    })
  ],
)

=== Prémiètre et aire

Calculer le périmètre ($P$) et l'aire ($A$) :

#grid(
  columns: (1.4fr, 1fr),
  row-gutter: 14pt,
  column-gutter: 12pt,
  align: (left + horizon, center + horizon),


  // Ligne 2 : Rectangle
  [
    #underline[Rectangle :]
    - Périmètre : $P = 2 times (L + l)$
    - Aire : $A = L times l$
  ],
  [
    #cetz.canvas(length: 0.85cm, {
      import cetz.draw: *
      // Rectangle (aire) et contour (périmètre)
      rect((0, 0), (3.0, 1.6), fill: luma(230), stroke: (paint: black, thickness: 1.5pt))
      // Codage des 4 angles droits
      rect((0, 0), (0.28, 0.28), fill: white, stroke: 0.8pt)
      rect((2.72, 0), (3.0, 0.28), fill: white, stroke: 0.8pt)
      rect((0, 1.32), (0.28, 1.6), fill: white, stroke: 0.8pt)
      rect((2.72, 1.32), (3.0, 1.6), fill: white, stroke: 0.8pt)
      // Codage côtés égaux
      line((1.45, -0.1), (1.45, 0.1), stroke: 0.9pt)
      line((1.55, -0.1), (1.55, 0.1), stroke: 0.9pt)
      line((1.45, 1.5), (1.45, 1.7), stroke: 0.9pt)
      line((1.55, 1.5), (1.55, 1.7), stroke: 0.9pt)
      line((-0.1, 0.8), (0.1, 0.8), stroke: 0.9pt)
      line((2.9, 0.8), (3.1, 0.8), stroke: 0.9pt)
      // Libellés L et l
      content((1.5, -0.35), text(size: 8.5pt)[$L$])
      content((3.45, 0.8), text(size: 8.5pt)[$l$])
      // Légende Aire
      content((1.5, 0.8), text(size: 8.5pt, fill: luma(100))[*Aire*])
    })
  ],

  // Ligne 1 : Triangle
  [
    #underline[Triangle :]
    - Périmètre : $P = a + b + c$
    - Aire : $A = (b times h) / 2$
  ],
  [
    #cetz.canvas(length: 0.85cm, {
      import cetz.draw: *
      // Triangle (aire) et contour (périmètre)
      line((0, 0), (3.2, 0), (1.1, 2.0), close: true, fill: luma(230), stroke: (paint: black, thickness: 1.5pt))
      // Hauteur h en pointillés rouges
      line((1.1, 2.0), (1.1, 0), stroke: (paint: red, dash: "dashed", thickness: 1.2pt))
      // Codage angle droit
      rect((1.1, 0), (1.4, 0.3), fill: white, stroke: 0.8pt)
      // Libellés des côtés (a, b, c) et hauteur (h)
      content((1.6, -0.35), text(size: 8.5pt)[$b$])
      content((0.35, 1.15), text(size: 8.5pt)[$a$])
      content((2.4, 1.15), text(size: 8.5pt)[$c$])
      content((1.35, 1.0), text(fill: red, size: 8.5pt)[$h$])
      // Légende Aire
      content((2.0, 0.55), text(size: 8.5pt, fill: luma(100))[*Aire*])
    })
  ],

  // Ligne 3 : Cercle / Disque
  [
    #underline[Cercle / Disque :]
    - Périmètre : $P = d times pi$ ou $2 times r times pi$
    - Aire : $A = pi times r times r = pi times r^2$
  ],
  [
    #cetz.canvas(length: 0.85cm, {
      import cetz.draw: *
      // Disque (aire) et cercle (périmètre)
      circle((0, 0), radius: 1.5, fill: luma(230), stroke: (paint: black, thickness: 1.5pt))
      // Centre
      circle((0, 0), radius: 0.06, fill: black)
      // Rayon r
      line((0, 0), (1.5, 0), stroke: (paint: red, thickness: 1.2pt))
      content((0.75, 0.28), text(fill: red)[$r$])
      // Diamètre d
      line((-1.5, 0), (0, 0), stroke: (paint: black, dash: "dashed", thickness: 1pt))
      content((-0.6, -0.35), text(size: 8.5pt)[$d = 2 times r$])
      // Légende Aire & Périmètre
      content((0, 0.75), text(size: 8.5pt, fill: luma(100))[*Aire*])
      content((1.4, 1.65), text(size: 8.5pt, fill: black)[*Périmètre*])
    })
  ]
)
