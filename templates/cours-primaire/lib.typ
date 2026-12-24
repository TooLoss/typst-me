// template cours primaire (@local/cours-primaire:0.1.0)

#let font-size = 12pt
#let header-size = 20pt
#let gap = 0.5cm

#let ex-counter = counter("exercice")
#let corrections-state = state("corrections", ())

#let footer = {
  context [
    Page #counter(page).display() sur #counter(page).final().first()
  ]
}

#let set-page(doc) = {
  set text(
    font: "Andika",
    size: font-size,
  )

  show math.equation.where(block: false): box

  set page(
    margin: (x: 2cm, y: 1.5cm),
    footer: [
      #align(right)[
        Cours particuliers -- Bilèle #h(1fr) #footer
      ]
    ],
  )

  show heading.where(level: 1): set text(size: header-size)
  show heading.where(level: 1): set block(above: 1.8em, below: 0.9em)
  show heading.where(level: 2): set block(above: 1.9em, below: 0.8em)

  doc
}

#let header(
  classe: "cm2",
  matiere: "Français",
  titre: "Conjugaison des différents groupes",
  nom: none,
  date: ""
) = {
  let title-block = grid(
    columns: (auto, auto),
    column-gutter: 1em,
    align: (center + horizon, left + horizon),
    circle(
      radius: 20pt,
      fill: luma(180),
      stroke: (paint: black, thickness: 1pt, dash: "dashed"),
      align(center + horizon, classe),
    ),
    block[
      #set align(left)
      === #titre

      Cours particulier #if nom != none [ -- #nom]
    ],
  )

  grid(
    columns: (1fr, auto),
    align: (left + horizon, right + horizon),
    title-block,
    [
      #matiere \ #date
    ],
  )
}

#let exercice(body) = block(
  width: 100%,
  above: 1cm,
  below: 1cm,
  breakable: false
)[
  #ex-counter.step()
  === Exercice #context ex-counter.display("1")
  #body
]

#let input(
  length: auto,
  body
) = if length == auto {
  block(width: 100%, above: 0.6em, below: 0.6em)[
    #body
    #box(
      width: 1fr,
      stroke: (bottom: (paint: black, dash: "dotted")),
      outset: (bottom: 2pt)
    )
  ]
} else {
  box[
    #body
    #box(
      width: length,
      stroke: (bottom: (paint: black, dash: "dotted")),
      outset: (bottom: 2pt)
    )
  ]
}

#let input-space(
  length: 100%
) = box(
  width: length,
  baseline: 20%,
  line(stroke: (paint: black, dash: "dotted"), length: 100%)
)

#let correction(body) = context {
  let num = ex-counter.get().first()
  corrections-state.update(list => {
    list.push((num: num, content: body))
    list
  })
}

#let afficher-correction(titre: "Corrections") = context {
  let list = corrections-state.get()
  if list.len() > 0 {
    pagebreak()
    [== #titre]
    for item in list [
      #block(above: 0.8em, below: 0.8em, breakable: false)[
        *Exercice #item.num :* \
        #item.content
      ]
    ]
  }
}
