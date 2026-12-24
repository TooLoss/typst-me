#import "@local/cours-primaire:0.1.0": *

#show: set-page

#header(
  classe: "cm2",
  matiere: "Français",
  titre: "Conjugaison, accords & homophones",
  nom: "Chloé",
  date: "24/12/2026"
)

#v(gap)

== L'imparfait : toutes les terminaisons

À l'imparfait, tous les verbes (1er, 2e, 3e groupes, être et avoir) ont les
mêmes terminaisons : -ais, -ais, -ait, -ions, -iez, -aient.

#table(
  columns: 7,
  fill: (x, y) => if y == 0 or x == 0 { luma(220) },
  [Pronom], [Term.], [1er gr. (chanter)], [2e gr. (finir)], [3e gr. (prendre)], [être], [avoir],
  [je], [-ais], [je chantais], [je finissais], [je prenais], [j'étais], [j'avais],
  [tu], [-ais], [tu chantais], [tu finissais], [tu prenais], [tu étais], [tu avais],
  [il], [-ait], [il chantait], [il finissait], [il prenait], [il était], [il avait],
  [nous], [-ions], [nous chantions], [nous finissions], [nous prenions], [nous étions], [nous avions],
  [vous], [-iez], [vous chantiez], [vous finissiez], [vous preniez], [vous étiez], [vous aviez],
  [ils], [-aient], [ils chantaient], [ils finissaient], [ils prenaient], [ils étaient], [ils avaient],
)

== Le passé simple : toutes les terminaisons

Au passé simple, les terminaisons changent selon le groupe ou la famille du verbe. Il existe 4 séries de terminaisons.

#table(
  columns: 5,
  fill: (x, y) => if y == 0 or x == 0 { luma(220) },
  [Pr.], [Série en -a (1er gr. + aller)], [Série en -i (2e gr. + certains 3e gr.)], [Série en -u (certains 3e gr.)], [Série en -in (venir, tenir et dérivés)],
  [je], [-ai (chantai)], [-is (finis, pris)], [-us (pus, sus)], [-ins (vins, tins)],
  [tu], [-as (chantas)], [-is (finis, pris)], [-us (pus, sus)], [-ins (vins, tins)],
  [il], [-a (chanta)], [-it (finit, prit)], [-ut (put, sut)], [-int (vint, tint)],
  [nous], [-âmes (chantâmes)], [-îmes (finîmes, prîmes)], [-ûmes (pûmes, sûmes)], [-înmes (vînmes)],
  [vous], [-âtes (chantâtes)], [-îtes (finîtes, prîtes)], [-ûtes (pûtes, sûtes)], [-întes (vîntes)],
  [ils], [-èrent (chantèrent)], [-irent (finirent, prirent)], [-urent (purent, surent)], [-inrent (vinrent)],
)

Verbes irréguliers les plus courants :
- être (je fus, tu fus, il fut, nous fûmes, vous fûtes, ils furent)
- avoir (j'eus, tu eus, il eut, nous eûmes, vous eûtes, ils eurent)
- faire (je fis, il fit, ils firent)
- dire (je dis, il dit, ils dirent)
- voir (je vis, il vit, ils virent)
- prendre (je pris, il prit, ils prirent)
- pouvoir (je pus, il put, ils purent)
- savoir (je sus, il sut, ils surent)
- vouloir (je voulus, il voulut, ils voulurent)
- venir / tenir (je vins / tins, il vint / tint, ils vinrent / tinrent).

== Les homophones grammaticaux

Des *homophones* sont des mots qui se prononcent de la même façon, mais qui ne s'écrivent pas pareil.

#table(
  columns: (auto, auto, 1.3fr, 1.2fr, 1.5fr),
  inset: 7pt,
  align: (center + horizon, center + horizon, left + horizon, left + horizon, left + horizon),
  table.header([*Paire*], [*Forme*], [*Règle*], [*Astuce*], [*Exemple*]),

  table.cell(rowspan: 2)[*leur / leurs*],
    [*leur*], [Devant un verbe (invariable, jamais de *s*)], [Remplacer par *lui*], [Je *leur* parle → Je *lui* parle.],
    [*leur / leurs*], [Devant un nom (s'accorde avec le nom)], [Singulier / Pluriel], [Ils rangent *leur* valise / *leurs* affaires.],

  table.cell(rowspan: 2)[*c'est / s'est*],
    [*c'est*], [Démonstratif], [Remplacer par *cela est* ou *c'était*], [*C'est* une bonne idée → *Cela est* une bonne idée.],
    [*s'est*], [Verbe pronominal], [Conjuguer (*je me suis / tu t'es*)], [Elle *s'est* trompée → *Je me suis* trompé.],

  table.cell(rowspan: 2)[*ces / ses*],
    [*ces*], [Démonstratif (montrer)], [Dire *ce / cette* ou ajouter *-là*], [Regarde *ces* oiseaux → ces oiseaux*-là*.],
    [*ses*], [Possessif (appartenance)], [Dire *les siens / siennes* ou *son / sa*], [Julien a oublié *ses* lunettes → *les siennes*.],

  table.cell(rowspan: 2)[*on / on n'*],
    [*on*], [Pronom sujet (phrase affirmative)], [Remplacer par *il*], [*On* écoute le cours → *Il* écoute.],
    [*on n'*], [Sujet + négation devant une voyelle (*pas, plus, jamais, rien*)], [Remplacer par *il n'*], [*On n'*entend plus rien → *Il n'*entend plus rien.],
)
