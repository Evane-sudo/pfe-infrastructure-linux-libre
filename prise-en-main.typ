// ==========================================
// 1. DÉFINITION DU STYLE (Basé sur conf.typ)
// ==========================================

// Couleurs
#let primary-color = rgb("#1057C8") // Bleu
#let secondary-color = rgb("#333333") // Gris foncé
#let accent-color = rgb("#E63946") // Rouge

// Fonction de mise en page (Template)
#let project(
  title: "",
  subtitle: "",
  authors: (),
  version: "1.0",
  date: none,
  body,
) = {
  // Métadonnées
  set document(author: authors, title: title)

  // Configuration de la page
  set page(
    paper: "a4",
    margin: (x: 1.5cm, y: 3cm),
    numbering: "1 / 1",
    header: context {
      if counter(page).get().first() > 1 {
        set text(size: 9pt, fill: secondary-color)
        grid(
          columns: (1fr, 1fr),
          align(left)[#title], align(right)[#date | v#version],
        )
        line(length: 100%, stroke: 0.5pt + gray)
      }
    },
  )

  // Configuration du texte (Fallback sur Linux Libertine si EDF 2020 absent)
  set text(font: ("EDF 2020", "Linux Libertine"), fill: secondary-color, lang: "fr", size: 11pt)
  set par(justify: true)
  show math.equation: set text(weight: 400)

  // Configuration des titres
  set heading(numbering: "1.1.")
  show heading: it => {
    set text(fill: primary-color, weight: "bold")
    if it.level == 1 {
      // Saut de page pour les gros titres
      text(size: 18pt)[#it]
      line(length: 100%, stroke: 1pt + primary-color)
      v(1em)
    } else {
      text(size: 14pt)[#it]
      v(0.5em)
    }
  }

  // --- Page de Garde ---
  align(center)[
    #v(3em)
    #rect(
      width: 100%,
      stroke: none,
      fill: primary-color.lighten(90%),
      inset: 2em,
      radius: 5pt,
    )[
      #text(size: 24pt, weight: "bold", fill: primary-color)[#title]
      #v(1em)
      #text(size: 16pt, fill: secondary-color)[#subtitle]
    ]

    #v(2em)
    #line(length: 50%, stroke: 0.5pt + gray)
    #text(size: 12pt)[Document de prise en main et méthodologie d'audit]
    #line(length: 50%, stroke: 0.5pt + gray)

    #v(2fr)

    #text(size: 12pt)[
      *Auteurs :* \
      #authors.join(", ")
    ]

    #v(1em)
    #text(size: 11pt)[#date]
  ]

  pagebreak()

  // Table des matières
  outline(depth: 2, indent: auto)
  pagebreak()

  // Corps du texte
  body
}

// Macros pour les boîtes d'alerte (Style personnalisé)
#let alert-box(title, body) = {
  block(
    fill: rgb("#ffebee"), // Fond rouge clair
    stroke: (left: 4pt + accent-color),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
    [
      #text(weight: "bold", fill: accent-color)[⚠ #title] \
      #v(0.2em)
      #body
    ],
  )
}

#let tip-box(title, body) = {
  block(
    fill: rgb("#e8f5e9"), // Fond vert clair
    stroke: (left: 4pt + rgb("#27ae60")),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
    [
      #text(weight: "bold", fill: rgb("#27ae60"))[💡 #title] \
      #v(0.2em)
      #body
    ],
  )
}

// ==========================================
// 2. INITIALISATION DU DOCUMENT
// ==========================================

#show: project.with(
  title: "Guide de Prise en Main",
  subtitle: "Indice d'Autonomie Stratégique (IAS)",
  authors: (
    "Luca Soler",
    "Antoine Grenouillet",
    "Matteo Demichele",
    "Naël Michot",
    "Alexis Lulin",
    "Evane Lipou",
  ),
  date: datetime.today().display("[day]/[month]/[year]"),
  version: "1.0",
)

// ==========================================
// 3. CONTENU DU GUIDE
// ==========================================

= Introduction & Contexte

*En deux mots :* L'Indicateur d'autonomie stratégique (IAS) est un "Yuka de la souveraineté
numérique". Il permet de noter de 0 à 100 le niveau d'indépendance d'un logiciel.

*Pourquoi ce projet ?*
Dans un contexte géopolitique tendu, utiliser un logiciel n'est pas neutre. Les entreprises risquent
l'espionnage (Cloud Act) ou la perte de contrôle de leurs données. Le problème actuel est le
"Sovereign Washing" : le marketing brouille les pistes.

*Notre solution :* Une grille d'analyse objective pour mesurer la dépendance réelle, au-delà des
promesses commerciales.

= Vue d'ensemble : Les 6 Piliers

Pour calculer le score d'une solution, l'IAS analyse 6 dimensions critiques. Si un pilier
s'effondre, l'autonomie est compromise.

// Tu pourras insérer ton image ici avec #image("chemin/vers/image.png")
1. *AS1 | Données & Juridiction :* Où sont mes données et quelles lois s'y appliquent ?
2. *AS2 | Gouvernance :* Qui dirige l'entreprise éditrice ?
3. *AS3 | Licence & Ouverture :* Puis-je auditer et modifier le code ?
4. *AS4 | Interopérabilité :* Suis-je libre de partir (réversibilité) ?
5. *AS5 | Coût & Support :* Le modèle économique est-il sain ?
6. *AS6 | Pérennité & Sobriété :* Le projet est-il vivant et éco-conçu ?

= Prérequis & Outillage

La méthodologie complète est implémentée dans un tableur automatisé au format ouvert.

== Matériel nécessaire
- *Un tableur :* Nous recommandons *LibreOffice Calc* (ou Excel).
- *Le fichier Template :* `questionnaire-ias-v1.0-template.ods` (fourni dans les livrables).

= Déroulement d'un audit (Pas à Pas)

Le fichier est conçu pour comparer plusieurs solutions au sein d'un même document.

== Étape 1 : Comprendre la grille de notation
Ouvrez le fichier et consultez d'abord l'onglet *Référentiel*. C'est votre boussole : il liste tous
les critères et définit précisément ce qui justifie une note de 0, 1, 3 ou 5 pour chacun d'eux.

== Étape 2 : Préparer l'évaluation d'un logiciel
Pour chaque logiciel à auditer (ex: "Solution A"), créez un nouvel onglet dans le tableur.
1. Dupliquez l'onglet modèle (nommé "Grille d'évaluation").
2. Renommez cet onglet avec le nom du logiciel (ex: "Zoom", "Teams").
3. Renseignez les informations de la solution en haut de la grille.

#tip-box("Comparatif", [
  Vous pouvez créer autant d'onglets que nécessaire. Cela permet de comparer directement plusieurs
  concurrents dans le même fichier.
])

== Étape 3 : Noter la solution
Remplissez la colonne "Réponses" avec la note attribuée pour chaque critère.
- Pour chaque ligne, référez-vous à l'onglet *Référentiel* pour choisir la bonne note (0, 1, 3 ou
  5).
- Si un critère est inadapté (ex: hébergement pour un outil hors-ligne), sélectionnez "Non
  Concerné".

== Étape 4 : Lecture des Résultats
Une fois la grille remplie, descendez tout *en bas du tableau* de l'onglet courant. Vous y trouverez
automatiquement calculés :
- Le score de chaque pilier (AS1 à AS6).
- La *Note Globale IAS* de la solution (sur 100).

#alert-box("Attention aux zéros", [
  Vérifiez si des critères ont obtenu la note 0 ("Non-Autonome"). Même avec une bonne moyenne
  générale, un 0 peut signaler un point de blocage critique.
])

= Évolution de la méthodologie

La méthodologie IAS est conçue pour être vivante ("Open Source"). Si vous souhaitez adapter l'outil
ou affiner les critères, voici la marche à suivre.

== 1. Mettre à jour l'outil d'audit
Le fichier `questionnaire-ias-v1.0-template.ods` contient la logique applicative. Toute modification
théorique doit être reportée ici.

=== A. Ajouter un critère ou une catégorie
Les piliers sont structurés de manière séquentielle dans les onglets.
1. *Onglet Référentiel :* Insérez une nouvelle ligne à l'endroit désiré (au sein d'un pilier
  existant). Renseignez les définitions pour les notes 0, 1, 3 et 5.
2. *Onglet Grille d'évaluation :* Insérez la même ligne au même endroit.
3. *Validation :* Vérifiez que les formules de calcul des totaux (en bas de chaque section) incluent
  bien cette nouvelle ligne.

=== B. Modifier le système de notation
Si vous souhaitez changer les valeurs (ex: remplacer 0/1/3/5 par 0/10/20/30) :
1. Faites la modification visuelle dans l'onglet *Référentiel*.
2. Mettez à jour les listes déroulantes (Validation des données) dans l'onglet *Grille
  d'évaluation*.

=== C. Créer un nouveau Pilier (ex: AS7)
Puisque les piliers sont listés les uns à la suite des autres, la procédure est similaire à l'ajout
d'un critère, mais à plus grande échelle.

1. *Onglet Référentiel :* Ajoutez votre nouveau bloc de critères (titre du pilier + lignes de
  critères) à la suite des piliers existants (après AS6).
2. *Onglet Grille d'évaluation :* Reproduisez cette structure (Titre + Lignes) à la suite du
  tableau.
3. *Calculs :* Créez une colonne pour "Pilier AS7" en bas dans "total" pour afficher la note.
4. *Synthèse :* N'oubliez pas d'ajouter les valeurs de ce pilier dans la formule de la note finale.

= Bonnes Pratiques & Pièges à éviter

Voici les retours d'expérience de l'équipe de conception. Lisez ceci pour pérenniser l'outil.

#v(1em)

#alert-box("Le piège de la Performance", [
  *Ne confondez pas IAS et Qualité.* \
  Une solution comme Microsoft 365 peut avoir une excellente ergonomie mais un score IAS très
  faible. L'IAS ne dit pas "C'est un mauvais logiciel", il dit *"C'est un logiciel qui vous rend
  dépendant"*.
])

#v(1em)

#alert-box("Le piège du Moyennage", [
  Nous avons interdit les notes intermédiaires (2 ou 4). Ne tentez pas de "lisser" les notes. Le
  passage du statut "Code Fermé" (0) à "Open Source" (3) est un effort majeur qui doit être valorisé
  par un saut de points.
])

#v(1em)

#tip-box("Astuce : La pondération dynamique", [
  N'ayez pas peur de marquer des critères comme "Non Concerné". Cela permet d'avoir une note juste
  qui ne pénalise pas un outil pour une fonctionnalité qu'il n'a pas vocation à remplir.
])

= Conclusion

Ce projet est une brique pour construire une informatique plus libre. En reprenant ce travail, vous
ne récupérez pas juste un document, mais une méthode d'aide à la décision stratégique.

