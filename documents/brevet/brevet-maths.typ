#import "@local/brevet:0.1.0": *
#import "@preview/cetz:0.5.3"
#import "@preview/ctz-euclide:0.3.0": *
#import "@preview/blockst:0.4.3": scratch, blockly, makecode, nepo, blockst, set-blockst

#let pentagon-pts(cx, cy, r, start-angle) = {
  range(5).map(i => {
    let a = start-angle + i * 72deg
    (cx + r * calc.cos(a), cy + r * calc.sin(a))
  })
}

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Automatismes",
    temps: 20,
    calculette: false,
    points: 6,
    remarques: [
      Pour chaque question, recopier sur la copie son numéro et la réponse correspondante.

      Pour cette partie, aucune justification n’est demandée.

      Pour les questions à choix multiple, une seule réponse est exacte.
    ],
  ),
  (
    partie: 2,
    titre: "Problèmes et exercices",
    temps: 100,
    calculette: true,
    points: 14,
  ),
)

#cover(
  matiere: "Mathématiques",
  serie: "Série générale",
  coeff: 2,
  parties: parties,
  remarques: [
    *À l’issue de la partie 1, les copies sont ramassées.*

    #regle-calculatrice(parties)
  ],
)

#show-partie(parties, 1)

#question()[
  Calculer $x = 2/3 + 3/4$

  #correction[
    $17 / 12$
  ]
]

#question()[
  Une boîte opaque contient 3 boules rouges et 5 boules vertes identiques et
  indiscernables au toucher. On pioche une boule au hasard. \
  Quelle est la probabilité qu’elle soit rouge ?

  #correction[
    $3 / 8$ ou $0,375$
  ]
]

#question()[
  #align(center)[
    #ctz-canvas(length: 1cm, {
      import cetz.draw: *

      ctz-init()
      ctz-def-points(J: (0.2, 1.3), L: (2.2, 3.3), K: (5.2, 0.3))

      ctz-draw(segment: ("J", "L"), stroke: black + 1.1pt)
      ctz-draw(segment: ("L", "K"), stroke: black + 1.1pt)
      ctz-draw(segment: ("K", "J"), stroke: black + 1.1pt)

      ctz-draw-angle(
        "K",
        "L",
        "J",
        radius: 0.85,
        fill: gray.darken(25%),
        stroke: black + 0.9pt,
      )

      ctz-draw-mark-right-angle(
        "J",
        "L",
        "K",
        size: 0.35,
      )

      ctz-draw-labels("J", "L", "K", J: "left", L: "above", K: "below right")
    })
  ]

  Recopier sur la copie et compléter avec des longueurs des côtés du triangle JLK
  pour que l’égalité ci-dessous soit vraie.

  #align(center)[
    $cos(hat(L K J)) = ...$
  ]

  #correction[
    $cos(hat(L K J)) = "LK"/"KJ"$
  ]
]

#question()[
  Recopier sur la copie la forme factorisée de l’expression $5x + 5$.

  #correction[
    $5(x+1)$
  ]
]

#question()[
  La distance entre la Terre et Mars est environ égale à 311 200 000 kilomètres. Donner la notation scientifique de 311 200 000. 

  #correction[
    $3,112 times 10^8$
  ]
]

#question()[
  #align(center)[
    #ctz-canvas(length: 1cm, {
      import cetz.draw: *

      ctz-init()
      ctz-def-points(J: (0.0, 0.0), L: (0.0, 4.0), K: (5.0, 0.0))

      ctz-draw(segment: ("J", "L"), stroke: black + 1.1pt)
      ctz-draw(segment: ("L", "K"), stroke: black + 1.1pt)
      ctz-draw(segment: ("K", "J"), stroke: black + 1.1pt)

      ctz-draw-mark-right-angle(
        "L",
        "J",
        "K",
        size: 0.35,
      )

      ctz-draw-measure-segment("J", "L", label: $3$, offset: 0.5, side: "left")
      ctz-draw-measure-segment("L", "K", label: $5$, offset: 0.5, side: "left")
      ctz-draw-measure-segment("J", "K", label: $x$, offset: 0.5, side: "right")

      // ctz-draw-labels("J", "L", "K", J: "left", L: "above", K: "below right")
    })
  ]

  Trouver la valeur de $x$

  #correction[
    Il faut utiliser le théorème de Pythagore.
    
    $x = 4$
  ]
]

#question()[
  Voici une série de nombres : 8 ; 19 ; 12 ; 3 ; 12 ; 25 ; 3 ; 11 ; 1 .

  Déterminer la médiane de cette série.

  #correction[
    La médiane est 11.
  ]
]

#question()[
  #cetz.canvas(length: 0.65cm, {
    import cetz.draw: *

    // Grid
    for x in range(-5, 4) { line((x, -3.3), (x, 3.5), stroke: luma(210) + 0.6pt) }
    for y in range(-3, 4) { line((-5.4, y), (3.4, y), stroke: luma(210) + 0.6pt) }

    // Axes
    line((-5.4, 0), (3.4, 0), stroke: 0.9pt, mark: (end: ">", fill: black))
    line((0, -3.3), (0, 3.5), stroke: 0.9pt, mark: (end: ">", fill: black))

    // Tick labels
    for x in (-5, -4, -3, -2, -1, 1, 2, 3) { content((x, 0), anchor: "north", padding: 0.12)[$#x$] }
    for y in (-3, -2, -1, 1, 2, 3) { content((0, y), anchor: "east", padding: 0.12)[$#y$] }
    content((0, 0), anchor: "north-east", padding: 0.1)[$0$]

    // Points
    let mark-pt(pt, lbl, anchor: "south-west") = {
      let (x, y) = pt
      let d = 0.09
      line((x - d, y - d), (x + d, y + d), stroke: 1pt)
      line((x - d, y + d), (x + d, y - d), stroke: 1pt)
      content(pt, anchor: anchor, padding: 0.14)[#lbl]
    }

    mark-pt((-4, 2), [A])
    mark-pt((-2, -1), [B], anchor: "north-east")
  })

  #sous-questions()[
    + Quelle est l’abscisse du point A ?
    + Quelle est la longueure AB ?
  ]

  #correction[
    a. L'abscisse du point $"A"$ est $-4$.

    b. La longueur $"AB"$ est $sqrt(13)$ (environ $3,6$).
  ]
]

#question()[
  Un article coûte 100€. Son prix baisse de 10%.

  #sous-questions()[
    + Recopier sur la copie le calcul permettant de trouver le prix final de l’article.
    + Le prix augmente ensuite de 10%, quelle est le nouveau prix ?
  ]

  #correction[
    a. $100 times 0,9$ ou $100 times (1 - 10/100)$

    b. Le nouveau prix est $99"€"$ (car $90 times 1,1 = 99$).
  ]
]

#show-partie(parties, 2)

#exercice()[

  On considère la figure suivante, où toutes les longueurs sont données en
  centimètre. Les points C, A et E sont alignés et les points B, A et D sont
  alignés.

  _La figure n’est pas représentée en vraie grandeur._

  #align(center)[
    #cetz.canvas(length: 0.45cm, {
      import cetz.draw: *

      // Calcul des coordonnées exactes (avec B à l'origine)
      let b = (0, 0)
      let a = (0, 4) // AB = 8 * cos(60°) = 4
      let d = (0, 13.6) // AD = 9.6 => y = 4 + 9.6 = 13.6
      let c = (-6.928, 0) // CB = 8 * sin(60°) ≈ 6.928
      let e = (16.628, 13.6) // DE = 19.2 * sin(60°) ≈ 16.628

      // 1. Droites horizontales parallèles (en bas et en haut)
      line((-8, 0), (18, 0), stroke: 1pt + gray.darken(20%))
      line((-8, 13.6), (18, 13.6), stroke: 1pt + gray.darken(20%))

      // 2. Droite verticale (BD)
      line((0, -0.8), (0, 14.5), stroke: 1pt + gray.darken(20%))

      // 3. Droite sécante oblique (CE)
      line((-7.8, -0.5), (17.6, 14.16), stroke: 1pt + gray.darken(20%))

      // 4. Symbole d'angle droit en B
      rect((0, 0), (-0.6, 0.6), stroke: 0.8pt)

      // 5. Arc de cercle pour l'angle de 60° en A
      arc((0, 2.7), start: 270deg, delta: -60deg, radius: 1.3, stroke: 0.8pt)
      content((-1.3, 2.3), [$60 degree$])

      // 6. Étiquettes des points (A, B, C, D, E)
      content((0.5, 4.7), [A])
      content((0.5, 0.6), [B])
      content((-7.3, 0.6), [C])
      content((0.6, 14.2), [D])
      content((16.2, 14.2), [E])

      // 7. Mesures des segments
      content((-4.0, 2.5), [8])
      content((-1.1, 8.8), [9,6])
      content((9.2, 8.0), [19,2])
    })
  ]

  #questions[
    + Prouver que le segment [AB] mesure 4 cm.
    + En utilisant la question précédente, démontrer que les droites (BC) et (DE) sont parallèles.
    + En déduire que la droite (DB) est perpendiculaire à la droite (DE).
    + Calculer l’aire du triangle ADE arrondie à l’unité.
  ]

  #correction[
    1. Dans le triangle ABC rectangle en B, $cos(hat(B A C)) = "AB"/"AC" => "AB" = 8 times cos(60 degree) = 4 "cm"$.

    2. $"AB"/"AD" = 4/(9,6) = 5/12$ et $"AC"/"AE" = 8/(19,2) = 5/12$. Les points B, A, D et C, A, E sont alignés dans le même ordre, donc d'après la réciproque du théorème de Thalès, $("BC") parallel ("DE")$.

    3. Puisque $("BC") parallel ("DE")$ et $("DB") perp ("BC")$, alors $("DB") perp ("DE")$.

    4. D'après Pythagore dans ADE rectangle en D, $"DE"^2 = 19,2^2 - 9,6^2 = 276,48 => "DE" = sqrt("276,48") approx 16,63 "cm"$. L'aire est $("AD" times "DE")/2 = (9,6 times sqrt("276,48"))/2 approx 80 "cm"^2$.
  ]
]

#pagebreak()

#exercice()[

  #align(center)[
    #cetz.canvas(length: 0.7cm, {
      import cetz.draw: *

      // Centre du pentagone régulier et rayon
      let cx = 0
      let cy = 0
      let r = 3.2

      // Sommets dans le sens trigonométrique (en partant du bas-droite E à -54°)
      // Angle intérieur = 108°, angle au centre = 72°
      let angle-e = -54deg
      let angle-f = 18deg
      let angle-g = 90deg
      let angle-h = 162deg
      let angle-d = 234deg

      let e = (cx + r * calc.cos(angle-e), cy + r * calc.sin(angle-e))
      let f = (cx + r * calc.cos(angle-f), cy + r * calc.sin(angle-f))
      let g = (cx + r * calc.cos(angle-g), cy + r * calc.sin(angle-g))
      let h = (cx + r * calc.cos(angle-h), cy + r * calc.sin(angle-h))
      let d = (cx + r * calc.cos(angle-d), cy + r * calc.sin(angle-d))

      // 1. Contour du pentagone DEFGHI (D -> E -> F -> G -> H -> D)
      line(d, e, f, g, h, close: true, stroke: 1pt + black)

      // 2. Demi-droite [Ey) dans le prolongement horizontal de [DE)
      let (ex, ey) = e
      let y-end = (ex + 3.4, ey)
      line(e, y-end, stroke: 1pt + black)

      // 3. Arc d'angle extérieur en E (entre la demi-droite [Ey) à 0° et [EF) à 72°)
      arc((ex + 1.0, ey), start: 0deg, delta: 72deg, radius: 1.0, stroke: 0.9pt + black)

      // 4. Étiquettes des sommets et de y
      content((d.at(0) - 0.25, d.at(1) - 0.35), [$D$])
      content((ex - 0.15, ey - 0.4), [$E$])
      content((f.at(0) + 0.35, f.at(1) + 0.1), [$F$])
      content((g.at(0), g.at(1) + 0.4), [$G$])
      content((h.at(0) - 0.4, h.at(1) + 0.1), [$H$])
      content((y-end.at(0) - 0.2, y-end.at(1) - 0.35), [$y$])
    })
  ]

  #questions[
    + Sur la figure ci-dessus, DEFGH est un pentagone régulier et le point E
      appartient à la demi-droite [Dy). On admet que tous les angles du
      pentagone régulier mesurent 108 degrés. \
      Justifier que l’anglê $hat(F E y)$ mesure 72 degrés.
    + Dans la suite de cet exercice, aucune justification n’est attendue.
      #sous-questions[
        + Compléter le bloc « pentagone » en ANNEXE, à rendre avec la copie, pour
          obtenir un pentagone régulier. La variable « longueur » permet de
          modifier la longueur des côtés du pentagone.
        + #[

            Camille, Lou et Zoé ont chacun codé un programme qui trace un pentagone et son image par l'une des transformations suivantes : translation, symétrie centrale, rotation.

            #v(0.4cm)

            #table(
              columns: (1fr, 1fr, 1fr),
              stroke: 0.6pt + black,
              inset: 6pt,
              align: (left + top, left + top, left + top),
              table.header(
                [Programme de Camille],
                [Programme de Lou],
                [Programme de Zoé],
              ),
              [
                #scratch(language: "fr", "
                quand @greenFlag est cliqué ::events
                effacer tout ::pen
                aller à x: (0) y: (0) ::motion
                s'orienter à (90) ::motion
                mettre [longueur v] à (60) ::variables
                pentagone ::event
                avancer de (120) pas ::motion
                pentagone
                ")
              ],
              [
                #scratch(language: "fr", "
                quand @greenFlag est cliqué ::events
                effacer tout ::pen
                aller à x: (0) y: (0) ::motion
                s'orienter à (90) ::motion
                mettre [longueur v] à (60) ::variables
                pentagone
                tourner @turnLeft de (60) degrés ::motion
                pentagone
                ")
              ],
              [
                #scratch(language: "fr", "
                quand @greenFlag est cliqué ::events
                effacer tout ::pen
                aller à x: (0) y: (0) ::motion
                s'orienter à (90) ::motion
                mettre [longueur v] à (60) ::variables
                pentagone
                tourner @turnLeft de (180) degrés ::motion
                pentagone
                ")
              ],
            )

            On rappelle que l'instruction « s'orienter à 90 » signifie que l'on s'oriente vers la droite.

            Les trois élèves ont effectué une copie d'écran de ce qu'ils ont obtenu sans indiquer ni leur prénom ni le nom de la transformation choisie.

            #table(
              columns: (1fr, 1fr, 1fr),
              rows: (auto, 4.4cm),
              stroke: 0.6pt + black,
              inset: 6pt,
              align: (left + horizon, left + horizon, left + horizon),
              table.header(
                [Copie d'écran 1],
                [Copie d'écran 2],
                [Copie d'écran 3],
              ),
              // Copie d'écran 1 : rotation d'angle 60°
              align(center + horizon)[
                #cetz.canvas(length: 0.55cm, {
                  import cetz.draw: *
                  let p1 = pentagon-pts(-0.5, 0, 1.5, 90deg)
                  let p2 = pentagon-pts(1.1, 0, 1.5, 90deg)
                  line(..p1, close: true, stroke: 0.9pt + black)
                  line(..p2, close: true, stroke: 0.9pt + black)
                })
              ],
              // Copie d'écran 2 : symétrie centrale
              align(center + horizon)[
                #cetz.canvas(length: 0.55cm, {
                  import cetz.draw: *
                  let p1 = pentagon-pts(0.7, 1.2, 1.35, 90deg)
                  let p2 = pentagon-pts(-0.9, -1, 1.35, 270deg)
                  line(..p1, close: true, stroke: 0.9pt + black)
                  line(..p2, close: true, stroke: 0.9pt + black)
                })
              ],
              // Copie d'écran 3 : translation horizontale
              align(center + horizon)[
                #cetz.canvas(length: 0.55cm, {
                  import cetz.draw: *
                  let p1 = pentagon-pts(-1.7, 0, 1.35, 90deg)
                  let p2 = pentagon-pts(1.7, 0, 1.35, 90deg)
                  line(..p1, close: true, stroke: 0.9pt + black)
                  line(..p2, close: true, stroke: 0.9pt + black)
                })
              ],
            )

            Compléter le tableau en ANNEXE, à rendre avec la copie, en associant le prénom
            de l’élève au numéro de sa copie d’écran ainsi qu’au nom de la
            transformation qu’il a choisie.

        ]
        + Sofia souhaite illustrer à l’aide d’un programme l’effet d’une homothétie sur un
          pentagone. \
          Le tableau en ANNEXE donne, dans le désordre, toutes les instructions utiles
          pour écrire ce programme. L’ordre d’apparition dans le programme de deux ins-
          tructions est précisé. \
          Compléter ce tableau sur l’ANNEXE, à rendre avec la copie, en indiquant l’ordre
          d’apparition de chacune des instructions dans le programme de Sofia.
      ]
    ]

    #correction[
      1. Les points D, E et y sont alignés, donc $hat(D E y) = 180 degree$. Ainsi $hat(F E y) = 180 degree - 108 degree = 72 degree$.

      2. a. `répéter (5) fois` et `tourner @turnRight de (72) degrés`.

      2. b. Camille : Copie d'écran 3 (Translation) ; Lou : Copie d'écran 1 (Rotation) ; Zoé : Copie d'écran 2 (Symétrie centrale).

      2. c. 1re : `quand @greenFlag est cliqué` ; 2e : `effacer tout` ; 3e : `aller à x: (0) y: (0)` ; 4e : `s'orienter à (90)` ; 5e : `mettre [longueur v] à (60)` ; 6e : `pentagone` ; 7e : `mettre [longueur v] à ((longueur) * (1.5))` ; 8e : `pentagone`.
    ]
]

#pagebreak()

#exercice()[
  On considère les fonctions $f$ et $g$ définies par : $f(x) = (x - 1)(x + 3)$
  et $g(x) = 2x + 1$.

  #questions[
    + Calculer $f(-4)$.
    + Déterminer l'antécédent de $2$ par la fonction $g$.
    + Développer et réduire $f(x) times g(x)$.
    + Lola affirme que les solutions de l’équation $f(x) = g(x)$ sont les mêmes
      que les solutions de l’équation $x^2 - 4 = 0$. A-t-elle raison ? Justifier.
    + Factoriser l'expression $x^2 - 4$, puis en déduire les solutions de l'équation $f(x) = g(x)$.
    + Factoriser l'expression $g(x)^2 - 16$.
  ]

  #correction[
    1. $f(-4) = (-4 - 1)(-4 + 3) = (-5) times (-1) = 5$.

    2. $2x + 1 = 2 => 2x = 1 => x = 1/2 = 0,5$.

    3. $f(x) = x^2 + 2x - 3$, donc $f(x) times g(x) = (x^2 + 2x - 3)(2x + 1) = 2x^3 + 5x^2 - 4x - 3$.

    4. Oui, Lola a raison car $f(x) = g(x) <=> x^2 + 2x - 3 = 2x + 1 <=> x^2 - 4 = 0$.

    5. $x^2 - 4 = (x - 2)(x + 2)$. Les solutions de $f(x) = g(x)$ sont $-2$ et $2$.

    6. $g(x)^2 - 16 = (2x + 1)^2 - 4^2 = (2x - 3)(2x + 5)$.
  ]
]

#page[
  #align(center)[
    *ANNEXE*
  ]

  #v(1.5cm)

  #columns(2, gutter: 0.1em)[
    Question 2.a.

    #scratch(language: "fr", "
    définir pentagone
    stylo en position d'écriture ::pen
    répéter () fois ::control
    avancer de (longueur) pas ::motion
    tourner @turnRight de () degrés ::motion
    fin ::control
    relever le stylo ::pen
    ")

    #colbreak()

    Question 2.b.

    #table(
      columns: (2.2cm, 2.8cm, 4.2cm),
      rows: (auto, 0.9cm, 0.9cm, 0.9cm),
      stroke: 0.6pt + black,
      inset: (x: 8pt, y: 6pt),
      align: (left + horizon, left + horizon, left + horizon),
      table.header(
        [Nom de l'élève],
        [Numéro de la copie d'écran],
        [Nom de la transformation],
      ),
      [Camille], [], [],
      [Lou], [], [],
      [Zoé], [], [],
    )

    #colbreak()
  ]

  Question 2.c.

  #table(
    columns: (1fr, 1fr),
    stroke: 0.6pt + black,
    inset: 6pt,
    align: (left + horizon, center + horizon),
    table.header(
      align(left + horizon)[Instruction],
      align(left + horizon)[Ordre d'apparition de l'instruction dans le programme de Sofia],
    ),
    [
      #scratch(language: "fr", "
      effacer tout ::pen
      ")
    ],
    [],
    [
      #scratch(language: "fr", "
      s'orienter à (90) ::motion
      ")
    ],
    [],
    [
      #scratch(language: "fr", "
      pentagone
      ")
    ],
    [$6^("e")$],
    [
      #scratch(language: "fr", "
      quand @greenFlag est cliqué ::events
      ")
    ],
    [$1^("re")$],
    [
      #scratch(language: "fr", "
      mettre [longueur v] à (60) ::variables
      ")
    ],
    [],
    [
      #scratch(language: "fr", "
      aller à x: (0) y: (0) ::motion
      ")
    ],
    [],
    [
      #scratch(language: "fr", "
      pentagone
      ")
    ],
    [],
    [
      #scratch(language: "fr", "
      mettre [longueur v] à ((longueur) * (1.5)) ::variables
      ")
    ],
    [],
  )
]

#afficher-corrections()
