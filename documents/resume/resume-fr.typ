#import "@local/resume:0.1.0": *

#set text(lang: "fr")

// who when where how why + final result
// quantitatif et qualitatif

#show: resume.with(
  gparams: (
    firstname: "El Haddadi",
    lastname: "Bilèle",
    lang: "fr",
    position: (
      "Étudiant ENSEEIHT",
      "Ingénieur logiciel",
    ),
    extra: (
      "Recherche stage de 2e année en Ingénierie Logicielle",
      "À partir de Juin 2027 (8 à 12 semaines).",
      "Toulouse / Île-de-France",
    ),
    picture: image("assets/picture.jpg"),
    show_picture: true,
    // contact: (
    //   (image("assets/website.svg"), "eportfolio.bilele.tech", "https://eportfolio.bilele.tech/"),
    //   (image("assets/github.svg"), "github.com/TooLoss", "https://github.com/TooLoss"),
    //   (image("assets/linkedin.svg"), "linkedin.com/in/bilele-elhaddadi",
    //   "https://www.linkedin.com/in/bilele-elhaddadi/"),
    //   (image("assets/mail.svg"), "bilele.elhaddadi@gmail.com",
    //   "mailto:bilele.elhaddadi@gmail.com"),
    //   (image("assets/phone.svg"), "+33 6 51 92 76 04", "tel:+33651927604"
    //   )
    contact: (
      // ("Portfolio : ", "eportfolio.bilele.tech", "https://eportfolio.bilele.tech/"),
      ("GitHub : ", "github.com/TooLoss", "https://github.com/TooLoss"),
      ("LinkedIn : ", "linkedin.com/in/bilele-elhaddadi", "https://www.linkedin.com/in/bilele-elhaddadi/"),
      ("Email : ", "bilele.elhaddadi@gmail.com", "mailto:bilele.elhaddadi@gmail.com"),
      ("Tél. : ", "+33 6 51 92 76 04", "tel:+33651927604"),
    )
  )
)

/* education */

#new_section("Formation")

#new_infos(
  "Toulouse INP-ENSEEIHT",
  ("Diplôme d'ingénieur en informatique", "Génie logiciel"),
  "31000 - Toulouse", (9, "2025"), (0, "actuel"),
  (
    "Compétences Techniques : Architecture logicielle, Systèmes concurrents & distribués, Systèmes d'exploitation, Réseaux, Intergiciels, Programmation (Objet, Fonctionnel), Modélisation.",
    "Soft Skills : Capacités d'analyse, leadership, communication, autonomie, travail collaboratif (Agile).",
  )
)

#new_infos(
  "CPGE - Lycée Jeanne d'Albret",
  ("MPSI", "MP"),
  "78100 - Saint-Germain-en-Laye", (9, "2023"), (7, "2025"),
  ("",)
)

#new_infos(
  "Lycée Alfred Kastler",
  ("Baccalauréat Général", "Maths Physique Informatique"),
  "95600 - Cergy", (7, "2023"), (7, "2023"),
  ("Mention très bien (TB)",)
)

/* experience */

#new_section("Expérience")

#new_infos(
  "Bureau net7",
  ("Trésorier",),
  "31000 - Toulouse", (5, "2026"), (0, "actuel"),
  (
    "Développement & Maintenance : Évolution et maintien en production de 10+ applications et services étudiants SaaS (Cloud, billetterie).",
    "Leadership & Communication : Animation de formations techniques (Git, Svelte, Algorithmie, Linux) et conférencier (Capitole du Libre, THCon, SWERC).",
    "Trésorerie : Gestion financière et budgétaire de l'association.",
  )
)

#new_infos(
  "Stagiaire à net7",
  ("Développeur Logiciel Full-Stack", "Application Web SaaS"),
  "31000 - Toulouse", (6, "2026"), (7, "2026"),
  (
    "Projet : Plateforme web SaaS d'intégration INP-Toulouse (+4 000 utilisateurs) - Conception et développement en équipe, authentification SSO (Authentik), conteneurisation et déploiement continu (Docker, Kubernetes).",
    "Résultat : Déployée avec succès pour +4 000 étudiants (Aen7), avec livraisons continues post-lancement pour l'ajout de fonctionnalités.",
  )
)

/* projects */

#new_section("Projets")

#new_project(
  "minishell",
  (
    "Interpréteur de commandes Unix (Shell) développé from scratch en C sous Linux.",
    "Gestion des processus (fork/execve), communication IPC (pipes), redirections I/O, signaux POSIX et mémoire partagée (mmap).",
    "Maîtriser la programmation système bas-niveau et l'architecture interne d'un OS.",
    "Shell robuste et sans fuite mémoire supportant l'exécution de pipelines complexes et tâches en arrière-plan.",
  )
)

#new_project(
  "DocScan Engine - Moteur de traitement d'image C++",
  (
    "Moteur autonome de numérisation et redressement de documents développé en C++ sans dépendance externe.",
    "Gestion de la mémoire et des structures / opérations matriciels.",
    "Concevoir un pipeline de vision par ordinateur haute performance avec algorithmie bas-niveau.",
    "Exécution native améliorée de 96% (de 1m30 pour Python natif à 2s), sans fuite mémoire",
  )
)

/* skills */

#new_section("Compétences")

#new_skill("Langages :", "C++, C, Java, Python, TypeScript, SQL, Bash, Ada")
#new_skill("Outils & Cloud :", "Git, CI/CD, Linux, Docker, Kubernetes, Authentification (SSO)")
#new_skill("Langues/Méthodes :", "Français (Natif), Anglais (B2), Agile (Scrum), Architecture logicielle")
#new_skill("Centres d'intérêt :", "Escalade, Modélisation 3D (Blender), Design graphique & UI")
