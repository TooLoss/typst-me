#import "@local/brevet:0.1.0": *
#import "@preview/cetz:0.3.2"
#import "@preview/zap:0.6.0"

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Les cellules vivantes",
    temps: 30,
    calculette: false,
    points: 10,
  ),
  (
    partie: 2,
    titre: "Inondation en France",
    temps: 30,
    calculette: false,
    points: 10,
  ),
)

#cover(
  matiere: "SCIENCES DE LA VIE ET DE LA TERRE",
  serie: "Série générale",
  coeff: 2,
  parties: parties,
  remarques: [
    Lors de l’épreuve du brevet, les disciplines évaluées sont les SVT et la physique-chimie.

    Les essais et les démarches engagés, même non aboutis sont pris en compte.

    #regle-calculatrice(parties)
  ],
)

#show-partie(parties, 1)

En 1839, les scientifiques Schleiden et Schwann énoncent la théorie cellulaire selon laquelle tous les êtres vivants sont constitués de cellules. Cependant, avec le perfectionnement des microscopes, on a découvert des micro-organismes de tailles et de structures très variées, parfois à l'origine de maladies infectieuses.

On cherche à comprendre ce qui unit tous les êtres vivants, puis à étudier la structure de deux micro-organismes et un moyen de s'en protéger.

#v(1cm)

*Document 1 : observation de différents êtres vivants au microscope optique*

On réalise des observations microscopiques de différents tissus et micro-organismes à des grossissements adaptés (les échelles ne sont pas respectées).

#figure(
  image("assets/cellules-comparaison.jpeg", width: 85%),
  caption: [
    Observations microscopiques : (A) épiderme d'oignon, (B) cellule de muqueuse buccale humaine, (C) paramécie (être vivant unicellulaire)
  ],
)

#question(points: 2)[
  À l’aide du document 1, citer le point commun à tous les êtres vivants observés qui permet de valider la théorie cellulaire, puis indiquer les trois éléments de base présents dans chacune de ces structures.
]

#v(1cm)

*Document 2 : comparaison entre une bactérie et un virus*

Les angines peuvent être causées par deux types de micro-organismes pathogènes : des bactéries (comme le *streptocoque*) ou des virus. Pour savoir comment traiter un patient, un médecin réalise un test rapide d'orientation diagnostique (TROD).

#block(breakable: false)[
  #table(
    columns: (1.2fr, 1.5fr, 1.5fr),
    align: (left + horizon, center + horizon, center + horizon),
    stroke: 0.6pt + luma(80),

    [*Caractéristiques*], [*Bactérie (ex : streptocoque)*], [*Virus (ex : virus de la grippe)*],
    [Taille moyenne], [1 µm (micromètre)], [0,1 µm (10 fois plus petit)],
    [Présence d’une membrane plasmique], [Oui], [Oui (ou enveloppe)],
    [Présence d’un cytoplasme et d’un noyau], [Cytoplasme présent, *pas de noyau* (ADN libre)], [*Pas de cytoplasme*, pas de noyau (ADN ou ARN protégé)],
    [Mode de multiplication], [Autonome (se divise seule dans un milieu nutritif)], [*Obligatoirement à l'intérieur d'une cellule hôte* (parasite)],
  )
]

#question(points: 2)[
  À l’aide du document 2, recopier les lettres des deux propositions exactes sur votre copie.

  #v(0.5cm)

  A : Les virus sont généralement plus grands que les bactéries.

  B : Les bactéries possèdent un cytoplasme mais pas de noyau.

  C : Un virus peut se multiplier seul sur une table ou dans un milieu nutritif.

  D : Les virus ont besoin de parasiter une cellule vivante pour se multiplier.

  E : Les bactéries et les virus possèdent tous les deux un noyau.
]

#v(1cm)

*Document 3 : action d’un antibiotique sur des micro-organismes (expérience)*

Un élève cultive en laboratoire des bactéries (*E. coli*) et des virus dans deux boîtes de Petri distinctes (contenant des cellules vivantes pour permettre la survie des virus). Il dépose au centre de chaque boîte une pastille imbibée d’un même antibiotique (la pénicilline) et observe les résultats après 24 heures à 37 °C.

#figure(
  image("assets/antibiogramme-experience.jpeg", width: 80%),
  caption: [
    Résultats de la culture après 24 h : boîte 1 (bactéries) et boîte 2 (virus dans des cellules hôtes). La zone claire (auréole) indique la destruction des micro-organismes.
  ],
)

*Note :* Dans la boîte 1, on observe une grande auréole claire autour de la pastille d'antibiotique. Dans la boîte 2, il n'y a aucune auréole claire autour de la pastille.

#question(points: 2)[
  Associer chaque conclusion au résultat expérimental correspondant en recopiant sur votre copie chaque lettre et le chiffre qui lui correspond.

  #v(0.5cm)

  #table(
    columns: (auto, auto),
    gutter: 1em,
    align: (left, left),
    stroke: none,

    [A. Présence d’une auréole claire (boîte 1)], [1. L'antibiotique est inefficace contre ce micro-organisme],
    [B. Absence d’auréole claire (boîte 2)], [2. L'antibiotique a empêché le développement des bactéries],
    [C. Température de 37 °C], [3. Condition permettant le développement des micro-organismes humains],
  )
]

#v(1cm)

#question(points: 4)[
  En utilisant les documents 2 et 3, expliquer pourquoi le médecin prescrit un antibiotique en cas d’angine bactérienne mais ne doit pas en prescrire en cas d’angine virale. Vous préciserez également un geste d’hygiène simple (ou une méthode préventive) permettant d'éviter la transmission de ces micro-organismes.

  _La qualité de la rédaction est prise en compte et valorisée dans cette question. Un minimum de 3 lignes est attendu._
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
