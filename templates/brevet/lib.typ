// template sujet du brevet (@local/brevet:0.1.0)
#let font-size = 13pt
#let header-size = 20pt
#let gap = 1.5cm

#let exo-counter = counter("exercice")
#let question-counter = counter("question")

#let corrections-state = state("corrections", ())
#let current-context = state("current-context", "")

#let footer = {
  context [
    Page #counter(page).display() sur #counter(page).final().first()
  ]
}

#let set-page(doc) = {
  set text(
    font: "Arial",
    size: font-size,
  )

  show math.equation.where(block: false): box

  set page(
    margin: (x: 2cm, y: 1.5cm, bottom: 3cm),
    footer: [
      #align(right)[
        #v(10pt)
        #footer
      ]
    ],
  )

  show heading.where(level: 1): set text(size: header-size)

  doc
}

#let format-duree(
  minutes,
  format-min: "min",
  format-h: "h",
) = {
  let h = calc.quo(minutes, 60)
  let m = calc.rem(minutes, 60)
  if h > 0 {
    let mm = if m < 10 { "0" + str(m) } else { str(m) }
    [#h #format-h #mm]
  } else {
    [#m #format-min]
  }
}

#let total-duree(parties) = {
  let total-min = parties.fold(0, (acc, p) => acc + p.temps)
  format-duree(total-min)
}

#let regle-calculatrice(parties) = {
  let calc-base = "la calculatrice avec mode examen actif ou sans mémoire « type collège »"
  let autorisees = parties.filter(p => p.calculette).map(p => str(p.partie))
  let interdites = parties.filter(p => not p.calculette).map(p => str(p.partie))

  let format-liste(nums) = {
    if nums.len() == 0 { "" }
    else if nums.len() == 1 { "la partie " + nums.at(0) }
    else if nums.len() == 2 { "les parties " + nums.at(0) + " et " + nums.at(1) }
    else {
      "les parties " + nums.slice(0, -1).join(", ") + " et " + nums.last()
    }
  }

  if interdites.len() == 0 and autorisees.len() > 0 [
    L’usage de #calc-base est autorisé pour l’ensemble de l’épreuve.
  ] else if autorisees.len() == 0 and interdites.len() > 0 [
    L’usage de #calc-base est interdit pour l’ensemble de l’épreuve.
  ] else [
    L’usage de #calc-base est interdit pour #format-liste(interdites) et autorisé pour #format-liste(autorisees).
  ]
}

#let double-frame(
  outer-stroke: 2pt + black,
  inner-stroke: 0.8pt + luma(60),
  gap: 6pt,
  inset: (x: 10pt, y: 20pt),
  width: 100%,
  body,
) = {
  block(
    width: width,
    stroke: outer-stroke,
    inset: gap,
    block(
      width: if width == auto { auto } else { 100% },
      stroke: inner-stroke,
      inset: inset,
      body,
    ),
  )
}

#let tables-parties(
  parties: (),
) = {
  let rows = parties.map(p => {
    let calc-txt = if p.calculette {
      "calculatrice autorisée"
    } else {
      "calculatrice interdite"
    }
    let pts-label = if p.points == 1 { "point" } else { "points" }

    (
      [
        Partie #p.partie - #p.titre \
        #format-duree(p.temps) (#calc-txt)
      ],
      [#p.points #pts-label],
    )
  }).flatten()

  table(
    columns: (3fr, 1fr),
    align: center + horizon,
    inset: 8pt,
    ..rows,
  )
}

// Single source of truth: derives total duration automatically from `parties`
#let cover(
  matiere: "Mathématiques",
  serie: "",
  coeff: 2,
  parties: (),
  remarques: [],
) = {
  page[
    #align(center)[
      = DIPLÔME NATIONAL DU BREVET

      = _SUJET D'ENTRAINEMENT_
    ]

    #align(bottom)[
      #double-frame[
        #align(center)[
          = #matiere

          #v(gap)

          #text(size: header-size, serie)

          #v(gap)

          #stack(
            dir: ltr,
            [Durée : #total-duree(parties)],
            1fr,
            [Coefficient : #coeff],
          )
        ]
      ]

      #v(gap)

      #align(center)[
        Dès que le sujet vous est remis, assurez-vous qu’il est complet.

        Ce sujet comporte #context [#counter(page).final().first()] pages numérotées de la
        page 1 à la page #context [#counter(page).final().first()].

        #v(gap)

        #tables-parties(parties: parties)

        #v(gap)

        #remarques
      ]
    ]
  ]
}

// Renders a party banner by looking up its number in `parties` (no manual `.at(i)`)
#let show-partie(parties, num) = {
  pagebreak()
  question-counter.update(0)
  let matches = parties.filter(p => p.partie == num)
  assert(matches.len() > 0, message: "Partie " + str(num) + " introuvable dans `parties`.")
  let p = matches.first()
  let pts-label = if p.points == 1 { "point" } else { "points" }

  v(0.8cm)
  align(center)[
    *Partie #p.partie - #p.titre - #p.points #pts-label - #format-duree(p.temps)*
  ]

  if "remarques" in p and p.remarques != none {
    v(0.6cm)
    align(center)[
      #set text(weight: "bold")
      #block(
        width: 100%,
        stroke: 1pt,
        inset: 1cm,
        p.remarques,
      )
    ]
  }
  v(0.6cm)
}

#let correction(label: none, body) = {
  context {
    let ctx = if label != none {
      label
    } else {
      let exo = exo-counter.get().first()
      let q = question-counter.get().first()
      let base = current-context.get()
      if base == "exercice" {
        "Exercice " + str(exo)
      } else {
        "Question " + str(q)
      }
    }

    let page-num = counter(page).get().first()

    // On ajoute l'entrée dans le tableau d'état
    corrections-state.update(arr => {
      arr.push((
        titre: ctx,
        page-sujet: page-num,
        contenu: body,
      ))
      arr
    })
  }
}

#let afficher-corrections(titre: "CORRIGÉ DU SUJET") = {
  pagebreak()
  align(center)[
    = #titre
  ]
  v(1cm)

  context {
    let list = corrections-state.final()
    if list.len() == 0 [
      _Aucune correction renseignée._
    ] else {
      for item in list {
        block(
          width: 100%,
          breakable: false,
          below: 1.2em,
          inset: (left: 10pt),
          stroke: (left: 2pt + luma(120)),
        )[
          *#item.titre* #h(1fr) #text(size: 10pt, fill: luma(100))[(Voir sujet p. #item.page-sujet)]
          #v(4pt)
          #item.contenu
        ]
      }
    }
  }
}

// Exercise block with optional title and points
#let exercice(
  titre: none,
  points: none,
  body,
) = {
  exo-counter.step()
  current-context.update("exercice")
  v(10pt)
  block(breakable: false)[
    #text(size: 13pt, weight: "bold")[
      Exercice #context exo-counter.display("1") #if points != none {[( #points points )]}
    ]
  ]
  v(6pt)
  body
}

#let questions(numbering: "1.", body) = {
  set enum(numbering: numbering, spacing: 1.3em)
  body
}

#let question(points: none, body) = {
  question-counter.step()
  current-context.update("question")
  v(8pt)
  block(breakable: false)[
    #text(weight: "bold")[
      Question #context question-counter.display("1")#if points != none [
        #let label = if points == 1 { "point" } else { "points" }
        (#points #label)
      ]
    ]
    #v(3pt)
    #body
  ]
}

#let sous-questions(body) = {
  set enum(numbering: "a.", spacing: 1em)
  body
}
