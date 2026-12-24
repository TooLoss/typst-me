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

// --- PARTIE 1 : TABLEAUX DE CONJUGAISON (DU SIMPLE AU COMPLIQUÉ) ---

#exercice[
  Complète le tableau avec les verbes conjugués à l'*imparfait* et au *passé simple*.

  #table(
    columns: (1.5fr, 1.3fr, 1.3fr),
    inset: 8pt,
    align: (left + horizon, center + horizon, center + horizon),
    [*Verbe (pronom)*], [*Imparfait*], [*Passé simple*],
    [Chanter (il)], [], [],
    [Finir (ils)], [], [],
    [Vendre (elle)], [], [],
    [Manger (nous)], [], [],
    [Lancer (je)], [], [],
    [Crier (nous)], [], [],
  )

  #correction[
    #table(
      columns: (1.5fr, 1.3fr, 1.3fr),
      inset: 6pt,
      align: (left + horizon, center + horizon, center + horizon),
      [*Verbe (pronom)*], [*Imparfait*], [*Passé simple*],
      [Chanter (il)], [chantait], [chanta],
      [Finir (ils)], [finissaient], [finirent],
      [Vendre (elle)], [vendait], [vendit],
      [Manger (nous)], [mangions], [mangeâmes],
      [Lancer (je)], [lançais], [lançai],
      [Crier (nous)], [criions], [criâmes],
    )
  ]
]

#exercice[
  Niveau difficile : attention aux radicaux irréguliers ! Complète le tableau.

  #table(
    columns: (1.5fr, 1.3fr, 1.3fr),
    inset: 8pt,
    align: (left + horizon, center + horizon, center + horizon),
    [*Verbe (pronom)*], [*Imparfait*], [*Passé simple*],
    [Avoir (ils)], [], [],
    [Être (il)], [], [],
    [Faire (nous)], [], [],
    [Dire (vous)], [], [],
    [Venir (je)], [], [],
    [Voir (ils)], [], [],
    [Pouvoir (elle)], [], [],
    [Savoir (tu)], [], [],
    [Prendre (ils)], [], [],
  )

  #correction[
    #table(
      columns: (1.5fr, 1.3fr, 1.3fr),
      inset: 6pt,
      align: (left + horizon, center + horizon, center + horizon),
      [*Verbe (pronom)*], [*Imparfait*], [*Passé simple*],
      [Avoir (ils)], [avaient], [eurent],
      [Être (il)], [était], [fut],
      [Faire (nous)], [faisions], [fîmes],
      [Dire (vous)], [disiez], [dîtes],
      [Venir (je)], [venais], [vins],
      [Voir (ils)], [voyaient], [virent],
      [Pouvoir (elle)], [pouvait], [put],
      [Savoir (tu)], [savais], [sus],
      [Prendre (ils)], [prenaient], [prirent],
    )
  ]
]

#v(gap)

// --- PARTIE 2 : PHRASES À COMPLÉTER (2 EXERCICES) ---

#exercice[
  Conjugue le récit au bon temps.

  + Le vent #input(length: 90pt)[(souffler)] fort et la pluie #input(length: 85pt)[(tomber)] sans arrêt. Soudain, la porte #input(length: 85pt)[(s'ouvrir)] en grand.
  + Les élèves #input(length: 95pt)[(écrire)] calmement leur dictée lorsque l'alarme #input(length: 85pt)[(retentir)] dans le couloir.
  + Alors que les chevaliers #input(length: 100pt)[(avancer)] dans la forêt sombre, un dragon #input(length: 75pt)[(surgir)] derrière les arbres et #input(length: 75pt)[(pousser)] un cri terrible.

  #correction[
    + *soufflait* (imparfait) / *tombait* (imparfait) / *s'ouvrit* (passé simple)
    + *écrivaient* (imparfait) / *retentit* (passé simple)
    + *avançaient* (imparfait) / *surgit* (passé simple) / *poussa* (passé simple)
  ]
]

#exercice[
  Lis bien la phrase en entier puis conjugue le verbe au temps demandé.

  + La meute de loups #input(length: 85pt)[(traverser - présent)] la plaine enneigée.
  + Les voisins de ma grand-mère #input(length: 110pt)[(arriver - passé composé)] ce matin.
  + Dans la grande salle du château, derrière les lourds rideaux, #input(length: 115pt)[(se cacher - imparfait)] les deux espions.
  + Le lion, suivi par ses lionceaux, #input(length: 100pt)[(s'approcher - passé simple)] lentement du point d'eau.
  + Ce sont eux qui #input(length: 80pt)[(avoir - passé composé)] raison depuis le début.
  + Ni la pluie ni le vent ne #input(length: 85pt)[(pouvoir - futur)] les arrêter !

  #correction[
    + *traverse* (sujet : _La meute de loups_ → singulier)
    + *sont arrivés* (sujet : _Les voisins de ma grand-mère_ → pluriel)
    + *se cachaient* (sujet inversé : _les deux espions_ → pluriel)
    + *s'approcha* (sujet : _Le lion_ → singulier)
    + *ont eu* (sujet : _qui_, remplace _eux_ → pluriel)
    + *pourront* (sujet : _Ni la pluie ni le vent_ → pluriel)
  ]
]

#v(gap)

// --- PARTIE 3 : NOUVEAU THÈME (HOMOPHONES GRAMMATICAUX) ---

#exercice[
  Lit la phrase et entoure la bonne orthographe.

  + Les élèves rangent (leur / leurs) affaires avant de sortir.
  + Elle (c'est / s'est) trompée sur la dernière question du problème.
  + (On / On n') entend plus le bruit des voitures depuis la forêt.
  + Regarde (ces / ses) magnifiques oiseaux qui volent vers le sud !
  + Mes cousins préparent (leur / leurs) valise pour partir en vacances.
  + (C'est / S'est) vraiment une excellente idée de réviser ensemble.
  + Julien a oublié (ces / ses) lunettes sur la table de la cuisine.
  + La maîtresse (leur / leurs) a expliqué la règle une deuxième fois.
  + (On / On n') avance bien dans notre exposé sur les volcans.
  + Léo (c'est / s'est) brossé les dents avant d'aller se coucher.
  + (Ces / Ses) exercices sont beaucoup plus faciles que ceux d'hier.
  + (On / On n') a jamais vu une tempête aussi violente dans la région.

  #correction[
    + *leurs* (affaires est au pluriel)
    + *s'est* (verbe pronominal _se tromper_)
    + *On n'* (phrase négative avec _plus_)
    + *ces* (on les montre du doigt : _ces oiseaux-là_)
    + *leur* (au singulier ici : _valise_)
    + *C'est* (démonstratif : _cela est_)
    + *ses* (les siennes, celles de Julien)
    + *leur* (devant le verbe _expliquer_, invariable : on peut dire _lui_)
    + *On* (phrase affirmative : _il avance bien_)
    + *s'est* (verbe pronominal _se brosser_ : _je me suis brossé_)
    + *Ces* (démonstratif : _ces exercices-là_)
    + *On n'* (phrase négative avec _jamais_ : _il n'a jamais vu_)
  ]
]

#afficher-correction()
