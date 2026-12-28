#import "@local/cours-primaire:0.1.0": *

#show: set-page

#header(
  classe: "cm2",
  matiere: "Français",
  titre: "Conjugaison & homophones",
  nom: "Chloé",
  date: "28/12/2026"
)

#v(gap)

// --- PARTIE 1 : CONJUGAISON COMPLÈTE AU PASSÉ SIMPLE ---

#exercice[
  Conjugue entièrement ces verbes très importants au *passé simple* (à toutes les personnes).

  #table(
    columns: (0.8fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
    inset: 7pt,
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    [*Pronom*], [*Être*], [*Avoir*], [*Faire*], [*Aller*],
    [je / j'], [], [], [], [],
    [tu], [], [], [], [],
    [il / elle], [], [], [], [],
    [nous], [], [], [], [],
    [vous], [], [], [], [],
    [ils / elles], [], [], [], [],
  )

  #v(6pt)

  #table(
    columns: (0.8fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
    inset: 7pt,
    align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    [*Pronom*], [*Venir*], [*Prendre*], [*Voir*], [*Pouvoir*],
    [je / j'], [], [], [], [],
    [tu], [], [], [], [],
    [il / elle], [], [], [], [],
    [nous], [], [], [], [],
    [vous], [], [], [], [],
    [ils / elles], [], [], [], [],
  )

  #correction[
    #table(
      columns: (0.8fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
      inset: 5pt,
      align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      [*Pronom*], [*Être*], [*Avoir*], [*Faire*], [*Aller*],
      [je / j'], [fus], [eus], [fis], [allai],
      [tu], [fus], [eus], [fis], [allas],
      [il / elle], [fut], [eut], [fit], [alla],
      [nous], [fûmes], [eûmes], [fîmes], [allâmes],
      [vous], [fûtes], [eûtes], [fîtes], [allâtes],
      [ils / elles], [furent], [eurent], [firent], [allèrent],
    )
    #v(4pt)
    #table(
      columns: (0.8fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
      inset: 5pt,
      align: (left + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
      [*Pronom*], [*Venir*], [*Prendre*], [*Voir*], [*Pouvoir*],
      [je / j'], [vins], [pris], [vis], [pus],
      [tu], [vins], [pris], [vis], [pus],
      [il / elle], [vint], [prit], [vit], [put],
      [nous], [vînmes], [prîmes], [vîmes], [pûmes],
      [vous], [vîntes], [prîtes], [vîtes], [pûtes],
      [ils / elles], [vinrent], [prirent], [virent], [purent],
    )
  ]
]

#v(gap)

// --- PARTIE 2 : TABLEAUX ET PHRASES DE CONJUGAISON ---

#exercice[
  Complète le tableau avec les verbes conjugués au *présent*, à l'*imparfait* et au *passé simple*.

  #table(
    columns: (1.5fr, 1.1fr, 1.1fr, 1.1fr),
    inset: 7pt,
    align: (left + horizon, center + horizon, center + horizon, center + horizon),
    [*Verbe (pronom)*], [*Présent*], [*Imparfait*], [*Passé simple*],
    [Commencer (nous)], [], [], [],
    [Voyager (ils)], [], [], [],
    [Dire (vous)], [], [], [],
    [Vouloir (je)], [], [], [],
    [Savoir (elle)], [], [], [],
    [Mettre (tu)], [], [], [],
    [Tenir (il)], [], [], [],
  )

  #correction[
    #table(
      columns: (1.5fr, 1.1fr, 1.1fr, 1.1fr),
      inset: 5pt,
      align: (left + horizon, center + horizon, center + horizon, center + horizon),
      [*Verbe (pronom)*], [*Présent*], [*Imparfait*], [*Passé simple*],
      [Commencer (nous)], [commençons], [commencions], [commençâmes],
      [Voyager (ils)], [voyagent], [voyageaient], [voyagèrent],
      [Dire (vous)], [dites], [disiez], [dîtes],
      [Vouloir (je)], [veux], [voulais], [voulus],
      [Savoir (elle)], [sait], [savait], [sut],
      [Mettre (tu)], [mets], [mettais], [mis],
      [Tenir (il)], [tient], [tenait], [tint],
    )
  ]
]

#exercice[
  Conjugue les verbes entre parenthèses à l'*imparfait* ou au *passé simple* selon le sens du récit.

  + La mer #input(length: 80pt)[(être)] calme et le soleil #input(length: 90pt)[(briller)]. Tout à coup, une grosse vague #input(length: 90pt)[(renverser)] le petit bateau.
  + Nous #input(length: 90pt)[(marcher)] tranquillement sur le sentier quand un cerf #input(length: 85pt)[(traverser)] juste devant nous.
  + Pendant que les pirates #input(length: 95pt)[(creuser)] le sable, leur capitaine #input(length: 85pt)[(apercevoir)] un coffre brillant et #input(length: 80pt)[(crier)] de joie.

  #correction[
    + *était* (imparfait) / *brillait* (imparfait) / *renversa* (passé simple)
    + *marchions* (imparfait) / *traversa* (passé simple)
    + *creusaient* (imparfait) / *aperçut* (passé simple) / *cria* (passé simple)
  ]
]

#exercice[
  Lis bien la phrase en entier, repère le sujet puis conjugue le verbe au temps demandé.

  + Le troupeau de moutons #input(length: 85pt)[(brouter - présent)] l'herbe fraîche.
  + Au fond de la grotte sombre #input(length: 100pt)[(briller - imparfait)] deux yeux jaunes.
  + Les amies de ma sœur #input(length: 105pt)[(partir - passé composé)] au cinéma.
  + C'est moi qui #input(length: 90pt)[(finir - futur)] le gâteau ce soir.
  + Le cheval, effrayé par l'orage, #input(length: 90pt)[(bondir - passé simple)] par-dessus la barrière.
  + Ni mon frère ni moi ne #input(length: 90pt)[(savoir - présent)] la réponse à cette énigme.

  #correction[
    + *broute* (sujet : _Le troupeau de moutons_ → singulier)
    + *brillaient* (sujet inversé : _deux yeux jaunes_ → pluriel)
    + *sont parties* (sujet : _Les amies de ma sœur_ → féminin pluriel)
    + *finirai* (sujet : _qui_, remplace _moi_ → 1re pers. du singulier)
    + *bondit* (sujet : _Le cheval_ → singulier)
    + *savons* (sujet : _Ni mon frère ni moi_ → 1re pers. du pluriel)
  ]
]

#v(gap)

// --- PARTIE 3 : HOMONYMES / HOMOPHONES GRAMMATICAUX ---

#exercice[
  Lis la phrase et entoure la bonne orthographe.

  + Les enfants mettent (leur / leurs) manteaux avant de sortir.
  + Il (a / à) oublié son cahier de brouillon (a / à) la maison.
  + Ce sont (mes / mais) chaussures préférées, (mes / mais) elles sont trop petites.
  + (On / Ont) dit que les dauphins (on / ont) une excellente mémoire.
  + (C'est / S'est) la première fois qu'il (c'est / s'est) levé si tôt !
  + (Ces / Ses) fleurs sentent très bon dans le jardin de ma grand-mère.
  + Paul a prêté (ces / ses) billes à son meilleur ami.
  + Les élèves (son / sont) concentrés sur (son / sont) évaluation de géométrie.
  + (Ou / Où) veux-tu aller : à la piscine (ou / où) au parc ?
  + Mon chien (et / est) très joueur, il (et / est) toujours content de me voir.

  #correction[
    + *leurs* (manteaux est au pluriel)
    + *a* (verbe avoir : _avait_) / *à* (préposition)
    + *mes* (déterminant possessif) / *mais* (conjonction : _cependant_)
    + *On* (pronom : _il dit_) / *ont* (verbe avoir : _avaient_)
    + *C'est* (démonstratif : _cela est_) / *s'est* (verbe pronominal _se lever_)
    + *Ces* (démonstratif : _ces fleurs-là_)
    + *ses* (possessif : les siennes, celles de Paul)
    + *sont* (verbe être : _étaient_) / *son* (déterminant possessif)
    + *Où* (lieu) / *ou* (choix : _ou bien_)
    + *est* (verbe être : _était_) / *est* (verbe être : _était_)
  ]
]

#afficher-correction()
