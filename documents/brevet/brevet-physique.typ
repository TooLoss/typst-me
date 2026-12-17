#import "@local/brevet:0.1.0": *
#import "@preview/cetz:0.3.2"
#import "@preview/zap:0.6.0"

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Eau air et tour Eiffel",
    temps: 30,
    calculette: true,
    points: 10,
  ),
  (
    partie: 2,
    titre: "Pile artisanale",
    temps: 30,
    calculette: true,
    points: 10,
  ),
)

#cover(
  matiere: "PHYSIQUE-CHIMIE",
  serie: "Série générale",
  coeff: 2,
  parties: parties,
  remarques: [
    Lors de l’épreuve du brevet, les disciplines évaluées sont les SVT et la physique-chimie.

    Les essais et les démarches engagés, même non aboutis sont pris en compte.

    #regle-calculatrice(parties)
  ],
)

#let arrow-line(from, to, stroke: 0.7pt, dir: false) = {
  place(
    top + left,
    line(start: from, end: to, stroke: stroke),
  )
  if dir {
    place(
      top + left,
      dx: to.at(0),
      dy: to.at(1) - 1.2pt,
      polygon(
        (0pt, 1.2pt),
        (4.5pt, 0pt),
        (4.5pt, 2.4pt),
      ),
    )
  }
}

#let tube-diagram(variant) = {
  block(width: 22mm, height: 48mm, clip: false, breakable: false)[
    #place(top + left, dx: 3mm, dy: 6mm,
      curve(
        stroke: 0.9pt,
        curve.move((0pt, 0pt)),
        curve.line((0pt, 30mm)),
        curve.cubic((0pt, 34mm), (10mm, 34mm), (10mm, 30mm)),
        curve.line((10mm, 0pt)),
      )
    )

    // Stopper
    #place(top + left, dx: 2.5mm, dy: 1.5mm,
      rect(width: 10.9mm, height: 4.5mm, fill: luma(200), stroke: 0.9pt)
    )

    // Tilted iron nail ("clou en fer")
    #place(top + left, dx: 4.5mm, dy: 21mm,
      line(start: (0.5mm, 14mm), end: (4.5mm, 1.5mm), stroke: 1pt)
    )
    #place(top + left, dx: 7.2mm, dy: 21.2mm,
      line(start: (0pt, 0pt), end: (3.2mm, 1.4mm), stroke: 2.2pt)
    )

    // Variant contents & callouts
    #if variant == "A" {
      for (x, y) in ((4.5mm, 33.5mm), (6.5mm, 34.5mm), (8.5mm, 33.5mm), (5.5mm, 32mm), (8mm, 32.2mm)) {
        place(top + left, dx: x, dy: y, circle(radius: 0.8pt, fill: luma(150), stroke: 0.5pt))
      }
      arrow-line((18mm, 22mm), (13.2mm, 22mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 20.5mm)[#text(size: 7.5pt)[clou en fer]]

      arrow-line((18mm, 33.5mm), (9.2mm, 33.5mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 31.5mm)[#text(size: 7.5pt)[Absorbeur d'humidité\ (il assèche l'air)]]
    } else if variant == "B" {
      arrow-line((3mm, 28mm), (13mm, 28mm))
      arrow-line((18mm, 22mm), (13.2mm, 22mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 20.5mm)[#text(size: 7.5pt)[clou en fer]]

      arrow-line((18mm, 32.5mm), (8mm, 32.5mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 31mm)[#text(size: 7.5pt)[eau]]
    } else if variant == "C" {
      arrow-line((3mm, 28mm), (13mm, 28mm))
      arrow-line((18mm, 22mm), (13.2mm, 22mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 20.5mm)[#text(size: 7.5pt)[clou en fer]]

      arrow-line((18mm, 32.5mm), (8mm, 32.5mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 31mm)[#text(size: 7.5pt)[eau salée]]
    } else if variant == "D" {
      arrow-line((3mm, 28mm), (13mm, 28mm))
      arrow-line((3mm, 15mm), (13mm, 15mm))
      arrow-line((3mm, 11.5mm), (13mm, 11.5mm))

      arrow-line((18mm, 13.2mm), (13.2mm, 13.2mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 11.7mm)[#text(size: 7.5pt)[huile]]

      arrow-line((18mm, 22mm), (13.2mm, 22mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 20.5mm)[#text(size: 7.5pt)[clou en fer]]

      arrow-line((18mm, 32.5mm), (8mm, 32.5mm), dir: true)
      place(top + left, dx: 18.5mm, dy: 30.5mm)[#text(size: 7.5pt)[eau privée de\ dioxygène]]
    }
  ]
}

#show-partie(parties, 1)

#figure(
  image("assets/tour_eiffel.jpg", width: 30%),
  caption: [par Benh LIEU SONG],
)

La tour Eiffel a été construite par Gustave Eiffel à l’occasion de l’Exposition
universelle de 1889. Elle est construite en fer brassé, matériau choisi par
Gustave Eiffel pour sa longévité quasi éternelle pour peu qu'il soit repeint
régulièrement. En effet, plusieurs facteurs comme l’eau, l’air et la pollution,
peuvent fragiliser ce métal entrainant la formation de rouille.

Un élève réalise la série d’expériences schématisées ci-dessous, afin d’étudier
l’influence de l’eau et de l’air dans le phénomène de corrosion du fer.

#block(breakable: false)[
  #table(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr),
    align: (left, center, center, center, center),
    stroke: 0.6pt + luma(80),

    table.cell(stroke: none)[], [A], [B], [C], [D],

    table.cell(stroke: none)[],
    tube-diagram("A"),
    tube-diagram("B"),
    tube-diagram("C"),
    tube-diagram("D"),

    [Conditions expérimentales],
    [Clou au contact de l'air sec seulement.],
    [Clou au contact de l'eau, sa tête dépasse dans l'air.],
    [Clou au contact de l'eau salée, sa tête dépasse dans l'air.],
    [Clou plongé dans de l'eau où le dioxygène a été enlevé. L'eau est recouverte d'huile.],

    [Observations au bout d'une semaine],
    [Aucun changement.],
    [Formation de rouille.],
    [Formation de rouille.],
    [Aucun changement.],
  )
]

La rouille est un mélange d’oxydes et d’hydroxydes de fer produit de la
corrosion du fer (Fe). La formation d’un hydroxyde de fer, de formule Fe(OH)2,
présent dans la rouille peut être modélisée par l’équation de la réaction
chimique suivante :

$ 2 "Fe" + 2 "H"_2"O" + "O"_2 -> 2 "Fe(OH)"_2 $

#question(points: 1)[
  Donner la définition d’une molécule, puis citer un exemple de molécule choisi
  dans le document précédent.

  #correction[
    Une molécule est électriquement neutre et est constituée de plusieurs atomes.
    Exemples : $"H"_2"O"$ ou $"O"_2$.
  ]
]

#question(points: 1)[
  Nommer les réactifs nécessaires à la formation de l’hydroxyde de fer $"Fe"( "O""H" )_2$

  #correction[
    Les réactifs nécessaires à la formation de l’hydroxyde de fer sont le fer, l’eau
    et le dioxygène.
  ]
]

#question(points: 1.5)[
  Expliquer en quoi l’équation ci-dessus permet de rendre compte de l’absence de
  formation de rouille dans le tube D.

  #correction[
    On observe que le tube D contient le clou en fer, de l’eau, mais pas de
    dioxygène et la rouille ne s’y forme pas. Or l’équation de la réaction
    indique que la formation de la rouille nécessite du dioxygène et qu’elle ne
    peut donc pas se produire sans dioxygène. L’équation de la réaction rend
    bien compte de l’absence de formation de rouille dans le tube D.
  ]
]

#block(breakable: false)[
  Pour retirer le dépôt de rouille qui s’est formé sur les clous des expériences B
  et C, une méthode possible consiste à plonger les clous dans un liquide acide
  pendant plusieurs heures. Le procédé est d’autant plus efficace que la
  concentration des ions $"H+"$ dans le liquide est importante. Le diagramme
  ci-après donne une indication du $"pH"$ de plusieurs liquides que l’on trouve
  habituellement dans une maison.
]

#v(1.5cm)

#figure(
  image("assets/ph.svg", width: 80%),
)

#question(points: 1.5)[
  Parmi les liquides domestiques figurant sur le diagramme ci-dessus, choisir, en
  justifiant votre réponse, celui qui est le plus efficace pour dissoudre le
  dépôt de rouille.

  #correction[
    Le liquide le plus efficace pour dissoudre le dépôt de rouille doit être un
    liquide acide. Or le caractère acide d’une solution est caractérisé par un
    $"pH" < 7$. Dans le diagramme, deux liquides sont acides : le lait $"pH" =
    6,5$ et le vinaigre blanc $"pH" = 2,5$.

    Plus le $"pH"$ d’une solution est faible, plus la concentration en ions $"H+"$
    est importante. Le liquide le plus acide sera donc le plus efficace pour
    dissoudre la rouille. Comme $2,5 < 6,5$, le vinaigre blanc est plus acide que
    le lait.

    Donc le liquide le plus efficace pour dissoudre le dépôt de rouille est le
    vinaigre blanc.
  ]
]

#v(1.5cm)

D’abord éclairée par des becs de gaz lors de sa construction, la tour Eiffel est
aujourd’hui équipée de plusieurs systèmes d’éclairage électrique. En plus de son
éclairage doré qui s’allume à la tombée de la nuit, la tour Eiffel scintille
pendant 5 minutes, toutes les heures, entre le coucher du soleil et la fermeture
de la tour. Le dispositif de scintillement est réalisé à base de 20 000 diodes
électroluminescentes (ou DEL), qui sont des systèmes d’éclairage économiques et
réputés pour leur longue durée de vie.

On dispose d’une DEL, d’un générateur de tension, d’un interrupteur, de fils de
connexion et d’un ampèremètre. Les symboles utiles sont rappelés dans le tableau
ci-après.

#let comp(body) = zap.circuit({
  import zap: *
  body
})

#table(
  columns: (1fr, 1fr, 1.15fr, 1fr, 1fr),
  align: center + horizon,
  stroke: 0.6pt + luma(80),

  [DEL], [Générateur], [Interrupteur], [Fils de connexion], [Ampèremètre],

  comp({
    import zap: *
    led("d1", (0, 0), (2.2, 0))
  }),

  comp({
    import zap: *
    vsource("s1", (0, 0), (2.2, 0))
  }),

  table(
    columns: 1fr,
    inset: 4pt,
    stroke: (x, y) => if y == 0 { (bottom: 0.6pt + luma(80)) } else { none },
    align: center,
    [
      ouvert \
      #comp({
        import zap: *
        switch("sw1", (0, 0), (2.2, 0), closed: false)
      })
    ],
    [
      fermé \
      #comp({
        import zap: *
        switch("sw2", (0, 0), (2.2, 0), closed: true)
      })
    ],
  ),

  comp({
    import zap: *
    wire((0, 0), (2.2, 0))
  }),

  comp({
    import zap: *
    ammeter("a1", (0, 0), (2.2, 0))
  }),
)

#question(points: 1.5)[
  Réaliser le schéma d’un circuit électrique permettant de mesurer l’intensité du
  courant électrique qui traverse la DEL lorsque celle-ci est allumée.

  #correction[
    #align(center)[
      #comp({
        import zap: *
        import cetz.draw: circle, line

        // Branche de gauche : générateur (vsource d'origine)
        vsource("g1", (0, 0), (0, 2.5))

        // Branche du haut : interrupteur fermé (avec les deux bornes)
        wire((0, 2.5), (1.0, 2.5))
        circle((1.0, 2.5), radius: 0.08, fill: black)
        line((1.0, 2.5), (1.9, 2.5), stroke: 1.1pt)
        circle((1.9, 2.5), radius: 0.08, fill: black)

        // DEL
        wire((1.9, 2.5), (3.0, 2.5))
        led("d1", (3.0, 2.5), (4.6, 2.5))
        wire((4.6, 2.5), (5.6, 2.5))

        // Branche de droite : ampèremètre
        ammeter("a1", (5.6, 2.5), (5.6, 0))

        // Branche du bas : fil de retour
        wire((5.6, 0), (0, 0))
      })
    ]
  ]
]

#v(1cm)

Afin de réduire le coût de la consommation électrique du monument, plusieurs
panneaux solaires et deux éoliennes ont été installés sur la tour Eiffel. On
propose de comparer la puissance produite par ces éoliennes à la consommation du
dispositif d’éclairage.

En moyenne sur l’année, le scintillement de la tour Eiffel se produit quatre
fois par nuit, pendant 5 minutes, et chaque DEL est allumée pendant 60 % du
temps de scintillement. Chaque DEL fonctionne sous une tension continue de 24 V
et absorbe une puissance électrique de 6 W lorsqu’elle est allumée.


#question(points: 1.5)[
  Calculer (en kWh) la valeur de la consommation électrique annuelle de ce
  système d’éclairage de la tour Eiffel.

  _On rappelle qu’un kilowattheure (kWh) correspond à l’énergie électrique
  consommée par un système de puissance électrique d’un kilowatt (kW) pendant une
  heure._

  #correction[
    E = énergie consommée par les DEL
    pendant un an

    $E = 20 000 times 6 times 0,60 times 365 times 4 / (1 000 times 12)$

    $E = 8 800 "kWh"$
  ]
]

#v(1cm)

Chaque année, l’énergie produite par l’ensemble des deux éoliennes est proche de
10 000 kWh.


#question(points: 1)[
  À partir des résultats précédents, déterminer, en justifiant votre réponse, si
  les éoliennes permettent d’alimenter le dispositif de scintillement en toute
  autonomie.

  #correction[
    $8 800 "kWh" < 10 000 "kWh"$, donc les 2
    éoliennes produisent assez d’énergie à
    l’année pour faire fonctionner le système
    de scintillement.
  ]
]

#show-partie(parties, 2)

Dans le cadre d'un projet scientifique, des élèves réalisent une pile artisanale
à l'aide d'un citron, d'une lame de zinc et d'une lame de cuivre afin
d'alimenter une diode électroluminescente (DEL / LED).

La lame de zinc est constituée d'atomes de zinc de symbole $"Zn"$ et de numéro
atomique $Z = 30$. Lors du fonctionnement de la pile, des atomes de zinc se
transforment en ions zinc de formule $"Zn"^(2+)$.

#question(points: 1)[
  Indiquer ce que représente le numéro atomique $Z = 30$ pour l'atome de zinc.
  En déduire, en justifiant, le nombre d'électrons contenus dans un atome de
  zinc.

  #correction[
    Le numéro atomique $Z = 30$ représente le nombre de protons (charges positives)
    contenus dans le noyau de l'atome de zinc.

    Un atome étant électriquement neutre, il contient autant d'électrons (charges
    négatives) que de protons. L'atome de zinc possède donc 30 électrons.
  ]
]

#question(points: 1)[
  À partir de la formule $"Zn"^(2+)$, expliquer comment un atome de zinc se
  transforme en ion zinc en précisant s'il a gagné ou perdu des électrons et en
  quel nombre.

  #correction[
    La formule de l'ion zinc est $"Zn"^(2+)$, ce qui signifie qu'il porte 2
    charges positives en excès. Pour devenir positif, un atome doit perdre des
    charges négatives : l'atome de zinc a donc perdu 2 électrons.
  ]
]

#question(points: 1)[
  Déterminer le nombre d'électrons que possède alors l'ion zinc $"Zn"^(2+)$.

  #correction[
    L'ion zinc $"Zn"^(2+)$ possède donc $30 - 2 = 28$ électrons.
  ]
]

#v(1cm)

Le jus de citron contenu dans le fruit joue le rôle d'électrolyte (solution
conductrice permettant le fonctionnement de la pile). Les élèves mesurent le pH
du jus de citron pur et relèvent une valeur de *2,4*.

#question(points: 1)[
  Indiquer si le jus de citron est une solution acide, neutre ou basique.
  Justifier la réponse.

  #correction[
    Le jus de citron a un $"pH"$ de $2,4$. Comme cette valeur est inférieure à $7$
    ($2,4 < 7$), il s'agit d'une solution acide.
  ]
]

#question(points: 1)[
  Nommer l'ion majoritairement responsable de l'acidité d'une solution aqueuse
  et donner sa formule chimique.

  #correction[
    L'ion majoritairement responsable de l'acidité d'une solution aqueuse est l'ion
    hydrogène, de formule chimique $"H"^+$.
  ]
]

#question(points: 1)[
  Les élèves diluent ce jus de citron en y ajoutant une grande quantité d'eau
  distillée ($"pH" = 7$). Préciser comment évolue la valeur du $"pH"$ de la solution
  (augmente, diminue ou reste constante) et indiquer si cette valeur peut
  dépasser 7. Justifier la réponse.

  #correction[
    Lorsqu'on dilue une solution acide avec de l'eau distillée ($"pH" = 7$), la
    solution devient moins acide : la valeur de son $"pH"$ augmente (elle se
    rapproche de 7).

    Non, elle ne peut pas dépasser $7$, car la solution est diluée avec de l'eau
    neutre : elle reste donc acide et son $"pH"$ ne peut que se rapprocher de $7$ sans
    jamais le franchir.
  ]
]

#v(1cm)

Une fois la pile citron branchée, la LED s'allume et éclaire faiblement pendant
plusieurs heures.

#question(points: 2)[
  Recopier et compléter la chaîne énergétique ci-dessous en choisissant parmi
  les formes d'énergie suivantes : _électrique, chimique, lumineuse, thermique,
  cinétique_.

  #align(center)[
    #block(inset: (y: 0.5em))[
      #set text(size: 0.95em)
      #grid(
        columns: (auto, auto, auto, auto, auto),
        align: horizon + center,
        column-gutter: 0.6em,
        box(stroke: 1pt, radius: 4pt, inset: 8pt)[
          *Pile citron* \
          #v(0.2em)
          #text(size: 0.85em)[(énergie #box(width: 2.2cm, stroke: (bottom: 0.5pt + black))[])]
        ],
        $arrow.long$,
        box(stroke: 1pt, radius: 4pt, inset: 8pt, fill: luma(245))[
          *LED* \
          #v(0.2em)
          #text(size: 0.85em)[_(convertisseur)_]
        ],
        $arrow.long$,
        box(stroke: (left: 1pt + luma(180)), inset: (left: 8pt, y: 4pt))[
          #align(left)[
            énergie #box(width: 2.2cm, stroke: (bottom: 0.5pt + black))[] *(utile)* \
            #v(0.4em)
            énergie #box(width: 2.2cm, stroke: (bottom: 0.5pt + black))[] *(perdue)*
          ]
        ]
      )
    ]
  ]

  #correction[
    #align(center)[
      #block(inset: (y: 0.5em))[
        #set text(size: 0.95em)
        #grid(
          columns: (auto, auto, auto, auto, auto),
          align: horizon + center,
          column-gutter: 0.6em,
          box(stroke: 1pt, radius: 4pt, inset: 8pt)[
            *Pile citron* \
            #v(0.2em)
            #text(size: 0.85em)[(énergie *électrique*)]
          ],
          $arrow.long$,
          box(stroke: 1pt, radius: 4pt, inset: 8pt, fill: luma(245))[
            *LED* \
            #v(0.2em)
            #text(size: 0.85em)[_(convertisseur)_]
          ],
          $arrow.long$,
          box(stroke: (left: 1pt + luma(180)), inset: (left: 8pt, y: 4pt))[
            #align(left)[
              énergie *lumineuse* *(utile)* \
              #v(0.4em)
              énergie *thermique* *(perdue)*
            ]
          ]
        )
      ]
    ]
  ]
]

#question(points: 2)[
  La pile citron fournit une puissance électrique moyenne $P = 0,01 "W"$ pendant
  une durée $t = 2 "h"$.

  Calculer l'énergie électrique $E$, exprimée en wattheures ($"Wh"$), consommée
  par la LED pendant ces 2 heures.

  _Rappel : $E = P times t$._

  #correction[
    On utilise la relation $E = P times t$ avec :

    $P = 0,01"W"$

    $t = 2 "h"$

    $ E = 0,01 times 2 = 0,02 "Wh" $
  ]
]

#afficher-corrections()
