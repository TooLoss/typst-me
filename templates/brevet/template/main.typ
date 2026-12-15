#import "@local/brevet:0.1.0": *

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Automatismes",
    temps: 20,
    calculette: true,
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
    calculette: false,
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

#exercice(titre: "Questions courtes", points: 6)[
  #questions[
    + Développer et réduire $(2x - 3)^2$.
    + Donner l’écriture scientifique de $0,000\,45$.
    + Résoudre l’équation $3x + 5 = 14$.
    + Calculer la médiane de la série : $8 ; 11 ; 12 ; 14 ; 19$.
  ]
]

#show-partie(parties, 2)

#exercice(titre: "Fonctions et tableur", points: 14)[
  On considère la fonction $f$ définie par $f(x) = x^2 - 4x + 3$.

  #questions[
    + Calculer l’image de $0$ par $f$.
    + #sous-questions[
        + Montrer que $f(x) = (x - 1)(x - 3)$.
        + En déduire les antécédents de $0$ par $f$.
      ]
    + Résoudre graphiquement ou algébriquement $f(x) = 3$.
  ]
]

#show-partie(parties, 1)

#question(points: 8)[
  Donner un diviseur de $387$ autre que $1$ et lui-même.
]

#question(points: 2)[
  Calculer $3/4 + 5/8$ sous forme irréductible.
]

// Style 1: Exercise with compact numbered questions
#show-partie(parties, 2)

#exercice(titre: "Fonctions", points: 14)[
  #questions[
    + Calculer l’image de $0$ par $f$.
    + Résoudre $f(x) = 3$.
  ]
]
