#import "@local/brevet:0.1.0": *

#show: set-page

#let parties = (
  (
    partie: 1,
    titre: "Compréhension - L'autobiographie",
    temps: 30,
    calculette: false,
    points: 20,
    remarques: [
      Les réponses doivent être rédigées et justifiées par des citations précises du texte, mises entre guillemets.
    ],
  ),
  (
    partie: 2,
    titre: "Compréhension - Le théâtre",
    temps: 30,
    calculette: false,
    points: 20,
    remarques: [
      Les réponses doivent être rédigées et justifiées par des citations précises du texte, mises entre guillemets.
    ],
  ),
  (
    partie: 3,
    titre: "Grammaire et compétences linguistiques",
    temps: 30,
    calculette: false,
    points: 20,
    remarques: [
      Une attention particulière sera portée à l'orthographe et à la clarté de la rédaction.
    ],
  ),
  (
    partie: 4,
    titre: "Rédaction",
    temps: 90,
    calculette: false,
    points: 40,
    remarques: [
      Vous traiterez au choix l'un des deux sujets proposés. Un brouillon est vivement conseillé.
    ],
  ),
)

#cover(
  matiere: "Français",
  serie: "Série générale",
  coeff: 2,
  parties: parties,
  remarques: [
    *L'usage du dictionnaire est autorisé uniquement pour la partie 4 (Rédaction).*
    
    Il est tenu compte de la présentation et de la maîtrise de la langue dans l'ensemble de l'épreuve.
  ],
)

// ============================================================================
// PARTIE 1 : AUTOBIOGRAPHIE
// ============================================================================

#show-partie(parties, 1)

#exercice()[
  *Texte A - Extrait de _La Promesse de l'aube_, Romain Gary (1960)*

  #v(0.3cm)

  #block(
    inset: (left: 1em, y: 0.5em),
    stroke: (left: 2pt + luma(160)),
  )[
    Ma mère revenait de ses périples à travers la ville enneigée, posait ses cartons à chapeaux dans un coin, s'asseyait, allumait une cigarette et me regardait avec un sourire radieux.

    - Qu'est-ce qu'il y a, maman ?
    - Rien. Viens m'embrasser.

    J'allais l'embrasser. Ses joues sentaient le froid. Elle me tenait contre elle, fixant, par-dessus mon épaule, quelque chose de lointain, avec un air émerveillé. Puis elle disait :

    - Tu seras ambassadeur de France.

    Je ne savais pas du tout ce que c'était, mais j'étais d'accord. Je n'avais que huit ans, mais ma décision était déjà prise : tout ce que ma mère voulait, j'allais le lui donner.

    - Bien, disais-je, nonchalamment.

    Aniela, assise près du poêle, me regardait avec respect. Ma mère essuyait des larmes de bonheur. Elle me serrait dans ses bras.

    - Tu auras une voiture automobile. Elle venait de parcourir la ville à pied, par dix degrés au-dessous de zéro.
    - Il faut patienter un peu, voilà tout.

    [...] Ma mère me parlait de la France comme d'autres mères parlent de Blanche-Neige et du Chat Botté et, malgré tous mes efforts, je n'ai jamais pu me débarrasser entièrement de cette image féerique d'une France de héros et de vertus exemplaires. Je suis probablement un des rares hommes au monde restés fidèles à un conte de nourrice.
  ]

  #v(0.3cm)

  #questions[
    + Relevez trois indices précis dans le texte qui montrent qu'il s'agit d'un récit autobiographique. Justifiez votre réponse.
    + Quelles qualités et quels sentiments la mère montre-t-elle envers son fils dans cet extrait ? Appuyez-vous sur des citations du texte pour justifier.
    + Comment le narrateur réagit-il face aux ambitions de sa mère ? Citez un passage du texte pour montrer la différence entre le point de vue de l'enfant et celui de l'adulte qui se souvient.
    + Quel est le rôle de la comparaison entre la France et les contes ("Blanche-Neige", "le Chat Botté") ?
  ]
]

// ============================================================================
// PARTIE 2 : LE THÉÂTRE
// ============================================================================

#show-partie(parties, 2)

#exercice()[
  *Texte B - Extrait des _Fourberies de Scapin_, Molière (Acte II, scène 7, 1671)*

  #v(0.3cm)

  #block(
    inset: (left: 1em, y: 0.5em),
    stroke: (left: 2pt + luma(160)),
  )[
    *GÉRONTE.* - Que diable allait-il faire dans cette galère ? \
    *SCAPIN.* - Il ne songeait pas à ce qui est arrivé. \
    *GÉRONTE.* - Va-t'en, Scapin, va-t'en vite dire à ce Turc que je vais envoyer la justice après lui. \
    *SCAPIN.* - La justice en pleine mer ! Vous moquez-vous des gens ? \
    *GÉRONTE.* - Que diable allait-il faire dans cette galère ? \
    *SCAPIN.* - Une méchante destinée conduit quelquefois les personnes. \
    *GÉRONTE.* - Il faut, Scapin, il faut que tu fasses ici l'action d'un serviteur fidèle. \
    *SCAPIN.* - Quoi, Monsieur ? \
    *GÉRONTE.* - Que tu ailles dire à ce Turc qu'il me renvoie mon fils, et que tu te mets à sa place jusqu'à ce que j'aie amassé la somme qu'il demande.
  ]

  #v(0.3cm)

  #questions[
    + Quel procédé comique Molière utilise-t-il principalement avec la réplique "Que diable allait-il faire dans cette galère ?" ? Quel trait de caractère de Géronte ce procédé met-il en évidence ?
    + Observez les types de phrases employés par Scapin et Géronte. Relevez une phrase exclamative et une phrase interrogative, puis expliquez l'effet qu'elles produisent sur le rythme de la scène.
    + Ce texte ne contient aucune didascalie. Proposez une didascalie pour Géronte et une pour Scapin afin de guider le jeu des comédiens (ton de la voix, gestuelle ou déplacement).
    + Quelle demande absurde Géronte fait-il à Scapin à la fin de l'extrait ? Qu'est-ce que cela révèle sur le caractère du maître ?
  ]
]

// ============================================================================
// PARTIE 3 : GRAMMAIRE ET COMPÉTENCES LINGUISTIQUES
// ============================================================================

#show-partie(parties, 3)

#exercice()[
  *Étude de la langue*

  #questions[
    + *Classes et fonctions grammaticales.* \
      Soit la phrase extraite du Texte A : \
      _"Ma mère me parlait de la France comme d'autres mères parlent de Blanche-Neige et du Chat Botté."_
      #sous-questions[
        + Donnez la *classe grammaticale* (nature) des mots suivants : "me", "France", "autres".
        + Donnez la *fonction grammaticale* de : "Ma mère" et "de la France".
      ]

    + *Valeurs des temps et modes.* \
      Relevez le temps et précisez la *valeur* des verbes en gras dans ces phrases :
      #sous-questions[
        + "Ma mère *revenait* de ses périples à travers la ville enneigée."
        + "Tu *seras* ambassadeur de France."
        + "Je *suis* probablement un des rares hommes au monde restés fidèles à un conte de nourrice."
      ]

    + *Formation des mots.* \
      Décomposez le mot "nonchalamment" (radical, suffixe) et donnez-en un synonyme adapté au contexte.

    + *Analyse logique (propositions).* \
      Soit la phrase : _"Je ne savais pas du tout ce que c'était, mais j'étais d'accord."_ \
      Délimitez les propositions entre crochets et donnez la nature de chacune d'elles (indépendante, coordonnée, subordonnée relative ou conjonctive).
  ]
]

#v(0.5cm)

#exercice()[
  *Réécriture*

  Réécrivez le passage suivant du Texte A en remplaçant *"Ma mère"* par *"Mes parents"* et en conjuguant les verbes au *présent de l'indicatif*. Faites toutes les modifications nécessaires.

  #v(0.3cm)

  #block(
    inset: (left: 1em, y: 0.5em),
    stroke: (left: 2pt + luma(160)),
  )[
    "Ma mère revenait de ses périples à travers la ville enneigée, posait ses cartons à chapeaux dans un coin, s'asseyait, allumait une cigarette et me regardait avec un sourire radieux."
  ]
]

// ============================================================================
// PARTIE 4 : RÉDACTION
// ============================================================================

#show-partie(parties, 4)

#exercice()[
  *Vous traiterez au choix l'un des deux sujets suivants.* \
  *Votre rédaction devra comporter au moins une trentaine de lignes (environ deux pages).*

  #v(0.4cm)

  *Sujet d'imagination*

  À la manière de Romain Gary dans le Texte A, rédigez un court récit autobiographique dans lequel vous racontez un souvenir d'enfance marquant (réel ou fictif) où un adulte (parent, professeur, grand-parent...) vous a fait une promesse ou vous a donné un conseil important.

  Vous veillerez à :
  - utiliser la première personne ("je") et les temps du passé ;
  - faire apparaître le double point de vue (vos sensations d'enfant et votre regard d'aujourd'hui) ;
  - insérer un court dialogue au style direct.

  #v(0.6cm)

  *Sujet de réflexion*

  Dans le Texte A, l'auteur raconte sa vie pour comprendre ce qui l'a construit. Dans le Texte B, Molière met en scène les défauts des hommes pour faire rire et réfléchir.

  Selon vous, l'autobiographie et le théâtre sont-ils deux moyens efficaces pour mieux se connaître et comprendre les autres ?

  Vous répondrez à cette question dans un développement organisé et argumenté, en vous appuyant sur les textes du sujet, vos lectures personnelles et votre culture cinématographique ou théâtrale.
]
