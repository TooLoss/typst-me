#import "@local/brevet:0.1.0": *
#import "@preview/cetz:0.3.2"
#import "@preview/zap:0.6.0"

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Physique-Chimie",
    temps: 30,
    calculette: true,
    points: 10,
  ),
  (
    partie: 2,
    titre: "SCIENCES DE LA VIE ET DE LA TERRE",
    temps: 30,
    calculette: true,
    points: 10,
  ),
)

#cover(
  matiere: "SCIENCES",
  serie: "Série générale",
  coeff: 2,
  parties: parties,
  remarques: [
    *Les 2 disciplines sont traitées sur la même copie.*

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
]

#question(points: 1)[
  Nommer les réactifs nécessaires à la formation de l’hydroxyde de fer $"Fe"( "O""H" )_2$
]

#question(points: 1.5)[
  Expliquer en quoi l’équation ci-dessus permet de rendre compte de l’absence de
  formation de rouille dans le tube D.
]

#block(breakable: false)[
  Pour retirer le dépôt de rouille qui s’est formé sur les clous des expériences B
  et C, une méthode possible consiste à plonger les clous dans un liquide acide
  pendant plusieurs heures. Le procédé est d’autant plus efficace que la
  concentration des ions $"H+"$ dans le liquide est importante. Le diagramme
  ci-après donne une indication du pH de plusieurs liquides que l’on trouve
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
]

#v(1cm)

Chaque année, l’énergie produite par l’ensemble des deux éoliennes est proche de 10 000 kWh.


#question(points: 1)[
  À partir des résultats précédents, déterminer, en justifiant votre réponse, si
  les éoliennes permettent d’alimenter le dispositif de scintillement en toute
  autonomie.
]

#show-partie(parties, 2)

#figure(
  image("assets/inondation.png", width: 70%),
  caption: [
    2025, septembre 22, La Provence du 22/09/25
  ],
)

Le dimanche 21 septembre 2025, plusieurs villes du sud de la France
métropolitaine ont connu en quelques heures d’importantes inondations.

Ainsi dans le centre-ville de Cassis (ville proche de Marseille) plus d'un mètre
d’eau douce a dévalé les rues.

Ces inondations sont dues à des pluies de plus en plus importantes chaque automne et sont de
plus en plus fréquentes. On cherche à en comprendre les causes.

#v(1cm)

*Document 1 : infographie présentant la différence entre météo et climat*

#figure(
  image("assets/doc1.png", width: 70%),
)

#question(points: 2)[
  À l’aide de l’introduction et du document 1, indiquer si l’épisode du 21
  septembre 2025 relève de la météo ou du climat. Justifier la réponse.
]

#v(1cm)

*Document 2A : déroulement d’un épisode méditerranéen*

Les épisodes méditerranéens se produisent surtout entre septembre et novembre,
au moment où la mer Méditerranée est encore assez chaude après l’été.

#figure(
  image("assets/cycle-eau.png", width: 70%),
)

*Etape ① :* évaporation de l’eau provenant de la mer. \
*Etape ➁ :* l’air chaud se charge de vapeur d’eau et remonte. \
*Etape ➂ :* au niveau des reliefs la masse d’air chaud et humide se condense en
nuages au contact de l’air froid. Les nuages bloqués par les reliefs entraînent
des pluies violentes. \
*Étape ➃ :* le niveau des cours
d’eau monte brutalement.

#v(1cm)

*Document 2B : modélisation de l’épisode méditerranéen*

Les élèves cherchent à vérifier l’hypothèse : « plus la mer est chaude, plus il
y a d’évaporation ». Ils reproduisent un épisode méditerranéen en utilisant le
modèle suivant.

*Principe de la modélisation :* l’eau évaporée du cristallisoir se condense en
gouttelettes au contact du film plastique froid. Les gouttelettes glissent le
long du film et tombent dans le bécher. L’eau ne peut pas traverser le film
plastique.

#figure(
  image("assets/svt-exp.png", width: 90%),
)

Les élèves réalisent une expérience dans laquelle ils font varier la température
de l’eau salée entre 15°C et 45°C (température maintenue à l’aide d’une plaque
chauffante).

Les glaçons sont renouvelés régulièrement pour maintenir le film plastique
froid.

A la fin de l’expérience, ils regardent les volumes d’eau recueillis dans les
béchers, ce qui correspond aux résultats des deux montages.

#v(1cm)

#block(breakable: false)[
  #table(
    columns: (1fr, 3fr),
    align: (center + horizon, center),
    stroke: 0.6pt + luma(80),

    [Montage], [Résultats (en mL)],
    [Montage 1], image("assets/table-1.png"),
    [Montage 2], image("assets/table-2.png"),
  )
]

#question(points: 2)[
  Associer les différentes parties du modèle (document 2B) à la réalité (document
  2A) en recopiant sur votre copie chaque lettre et le chiffre qui lui
  correspond.

  #v(0.5cm)

  #table(
    columns: (auto, auto),
    gutter: 1em,
    align: (left, left),
    stroke: none,

    [A. l’eau salée contenue dans le cristallisoir], [1. la pluie tombée au sol],
    [B. l’eau douce récupérée dans le bécher], [2. l’air froid],
    [C. les glaçons], [3. la mer],
  )
]

#question(points: 2)[
  En utilisant les résultats du document 2B, recopier les lettres des deux
  propositions exactes sur votre copie.

  #v(0.5cm)

  A : Le volume d’eau V1 du bécher est égal au volume d’eau V2 du bécher.
  
  B : Le volume d’eau V1 du bécher est inférieur au volume d’eau V2 du bécher.

  C : Le volume d’eau V1 du bécher est supérieur au volume d’eau V2 du bécher.

  D : L’hypothèse « plus la mer est chaude, plus il y a d’évaporation » est correcte.

  E : L’hypothèse « plus la mer est chaude, plus il y a d’évaporation » est fausse.
]

#v(1cm)

*Document 3 : quelques effets du réchauffement climatique sur la mer et l’air*

Le réchauffement climatique entraîne une augmentation des températures de l’eau
de mer et de l’air. Par ailleurs, plus la température de l’air augmente, plus la
masse de vapeur d’eau contenue dans cet air augmente aussi (plus l’air peut
contenir de la vapeur d’eau).

#question(points: 4)[
  En utilisant les documents 2A, 2B et 3, montrer que le réchauffement climatique
  peut augmenter l’importance des pluies des épisodes méditerranéens et
  favoriser la survenue des inondations.

  _La qualité de la rédaction est prise en compte et valorisée dans cette
  question. Un minimum de 3 lignes est attendu._
]
