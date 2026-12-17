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

  #correction[
  1. Il s'agit d'un récit autobiographique car :
  - L'auteur utilise la première personne du singulier (« Ma mère », « me », « J'allais »), montrant que le narrateur raconte sa propre histoire.
  - Il évoque un souvenir précis de son enfance (« Je n'avais que huit ans »).
  - Le récit est rétrospectif : on distingue la voix de l'adulte qui écrit au présent et fait le bilan de sa vie (« malgré tous mes efforts, je n'ai jamais pu me débarrasser entièrement de cette image féerique », « Je suis probablement un des rares hommes au monde restés fidèles à un conte de nourrice »).

  2. La mère fait preuve d'une grande tendresse et d'affection envers son fils (« avec un sourire radieux », « Elle me tenait contre elle », « essuyait des larmes de bonheur », « Elle me serrait dans ses bras »). Elle montre aussi beaucoup de courage et de dévouement malgré la pauvreté (« Elle venait de parcourir la ville à pied, par dix degrés au-dessous de zéro »). Enfin, elle est très ambitieuse et fière de lui (« Tu seras ambassadeur de France », « Tu auras une voiture automobile »).

  3. Face aux ambitions de sa mère, le narrateur enfant réagit avec docilité et confiance (« mais j'étais d'accord », « tout ce que ma mère voulait, j'allais le lui donner », « Bien, disais-je, nonchalamment »). On voit la différence de point de vue entre l'enfant naïf qui ne comprend pas tout (« Je ne savais pas du tout ce que c'était ») et l'adulte lucide qui se souvient avec recul et nostalgie (« malgré tous mes efforts, je n'ai jamais pu me débarrasser entièrement de cette image féerique d'une France de héros et de vertus exemplaires »).

  4. La comparaison entre la France et les contes (« Blanche-Neige », « le Chat Botté ») montre que la mère transmet à son fils une vision merveilleuse, idéalisée et presque irréelle du pays. Elle souligne aussi l'emprise durable de ces récits d'enfance sur l'imaginaire du narrateur adulte.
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

  #correction[
    1. Molière utilise principalement le comique de répétition (la phrase revient mot pour mot). Ce procédé met en évidence l'obsession de Géronte, son étroitesse d'esprit et son incapacité à accepter la situation ou à raisonner calmement.

    2.
    - Phrase exclamative : « La justice en pleine mer ! »
    - Phrase interrogative : « Que diable allait-il faire dans cette galère ? » (ou « Vous moquez-vous des gens ? » ou « Quoi, Monsieur ? »).
    Ces phrases courtes et vives accélèrent le rythme de l'échange. Elles rendent la scène dynamique en traduisant la panique et l'entêtement de Géronte face à l'ironie et à l'insolence de Scapin.

    3. Attendu : une didascalie cohérente pour Géronte (ton affolé, agacé ou suppliant ; gestuelle agitée, va-et-vient) et une pour Scapin (ton ironique, calme ou feignant la surprise ; hausser les épaules, lever les yeux au ciel).

    4. Géronte demande à Scapin d'aller se livrer lui-même au Turc comme otage à la place de son fils jusqu'à ce qu'il réunisse la rançon (« et que tu te mets à sa place jusqu'à ce que j'aie amassé la somme qu'il demande »). Cela révèle son égoïsme, sa lâcheté, son manque de considération pour son valet et surtout son avarice.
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

  #correction[
    1.a.
    - « me » : pronom personnel (complément)
    - « France » : nom propre
    - « autres » : déterminant indéfini

    1.b.
    - « Ma mère » : sujet (du verbe « parlait »)
    - « de la France » : complément d'objet indirect (COI) (du verbe « parlait »)

    2.a. « revenait » : imparfait de l'indicatif — valeur d'habitude (ou de répétition dans le passé).

    2.b. « seras » : futur simple de l'indicatif — valeur de certitude (prédiction / promesse dans l'avenir).

    2.c. « suis » : présent de l'indicatif — valeur d'énonciation (vrai au moment où l'auteur écrit).

    3. Formation de « nonchalamment » : radical *nonchal-* (ou *nonchalant*) + suffixe *-amment* (adverbe de manière). Synonyme adapté : *détaché*, *indifférent*, *désinvolte*, *paisiblement*, *avec insouciance*.

    4. Analyse logique :
    - `[Je ne savais pas du tout [ce que c'était]]` : proposition principale
    - `[ce que c'était]` : proposition subordonnée (interrogative indirecte / relative substantive)
    - `[mais j'étais d'accord.]` : proposition indépendante coordonnée (par la conjonction de coordination « mais »).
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

  #correction[
    « Mes parents *reviennent* de *leurs* périples à travers la ville enneigée, *posent* *leurs* cartons à chapeaux dans un coin, *s'assoient* (ou *s'asseyent*), *allument* une cigarette et me *regardent* avec un sourire radieux. »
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

  #correction[
    *Sujet d'imagination — Attendus :*
    - Récit cohérent centré sur un souvenir d'enfance avec une promesse ou un conseil d'un adulte.
    - Emploi de la 1re personne (« je ») et des temps du passé.
    - Présence du double point de vue (sensations de l'enfant vs. regard de l'adulte actuel).
    - Insertion d'un court dialogue correctement ponctué au style direct.
    - Maîtrise de la langue, richesse du vocabulaire et longueur respectée (~30 lignes).

    *Sujet de réflexion — Attendus :*
    - Réponse organisée (introduction, paragraphes argumentés avec connecteurs logiques, conclusion).
    - Arguments articulant l'autobiographie (introspection, mémoire, compréhension de soi) et le théâtre (mise en scène des défauts humains, distance comique/tragique, effet miroir).
    - Exemples précis issus des textes du sujet et de la culture personnelle (livres, films, pièces).
    - Nuances éventuelles (subjectivité de l'autobiographie, exagération théâtrale).
    - Maîtrise de la langue et longueur respectée (~30 lignes).
  ]
]

#afficher-corrections()
