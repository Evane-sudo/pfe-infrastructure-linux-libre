// conf.typ

// Définition des variables globales (Couleurs, etc.)
#let primary-color = rgb("#0055AA") // Bleu institutionnel/Souverain
#let secondary-color = rgb("#444444")
#let accent-color = rgb("#E63946")

// Fonction principale pour initialiser le document
#let project(
  title: "",
  subtitle: "",
  authors: (),
  version: "1.0",
  date: none,
  body,
) = {
  // 1. Configuration des métadonnées PDF
  set document(author: authors, title: title)

  // 2. Configuration de la page (A4, marges, en-tête/pied de page)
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

  // 3. Configuration du texte
  set text(font: "libertinus serif", lang: "fr", size: 11pt)
  show math.equation: set text(weight: 400)

  // 4. Configuration des titres
  set heading(numbering: "1.1.")
  show heading: it => {
    set text(fill: primary-color, weight: "bold")
    if it.level == 1 {
      pagebreak(weak: true)
      v(1em)
      text(size: 18pt)[#it]
      v(0.5em)
      line(length: 100%, stroke: 1pt + primary-color)
      v(1em)
    } else {
      v(0.5em)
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
      #text(size: 16pt, style: "italic", fill: secondary-color)[#subtitle]
    ]

    #v(4em)

    // Espace pour un logo éventuel
    // #image("assets/logo.png", width: 40%)

    #v(2fr)

    #text(size: 12pt)[
      *Auteurs :* \
      #authors.join(", ")
    ]

    #v(1em)
    #text(size: 11pt)[#date]
  ]

  pagebreak()

  // --- Table des matières ---
  outline(depth: 3, indent: auto)
  pagebreak()

  // --- Corps du document ---
  body
}

// Macros utilitaires pour le rapport
#let note(content) = {
  block(
    fill: luma(240),
    stroke: (left: 2pt + primary-color),
    inset: 1em,
    radius: 2pt,
  )[
    *Note :* #content
  ]
}

#let term(word) = {
  text(fill: primary-color, weight: "bold")[#word]
}

// Fonctions utilitaires pour le scoring
#let score-badge(score, color, text-color: white) = box(
  fill: color,
  outset: 3pt,
  radius: 2pt,
  text(weight: "bold", fill: text-color, size: 0.8em)[#score],
)

#let critical = score-badge("1/5", rgb("#e74c3c")) // Rouge
#let medium = score-badge("3/5", rgb("#f39c12"))   // Orange
#let sovereign = score-badge("5/5", rgb("#27ae60")) // Vert

// Définition de fonctions helper pour le style et le calcul de score
#let score-badge(val) = {
  let color = if val < 2.5 { rgb("#d32f2f") } else if val < 4.0 {
    rgb("#f57c00")
  } else { rgb("#388e3c") }
  box(
    fill: color.lighten(90%),
    stroke: 1pt + color,
    inset: (x: 6pt, y: 3pt),
    radius: 4pt,
    baseline: 20%,
  )[
    #text(fill: color, weight: "bold")[IASSN : #val / 5]
  ]
}

#let fact-sheet(name, origin, license, cost, iassn-score, details, analysis) = {
  block(
    fill: luma(250),
    stroke: (left: 4pt + luma(100)),
    inset: 12pt,
    width: 100%,
    below: 2em,
    [
      #grid(
        columns: (1fr, auto),
        align: (left, right),
        [#text(fill: primary-color, weight: "bold", size: 12pt)[#name]],
        score-badge(iassn-score),
      )

      #v(0.5em)
      *Origine :* #origin \
      *Licence :* #license \
      *Modèle Économique :* #cost

      #line(length: 100%, stroke: 0.5pt + luma(200))

      *Analyse IASSN :*
      #details

      #v(0.5em)
      #text(style: "italic")[#analysis]
    ],
  )
}

#import "@preview/echarm:0.3.1"

#let radar_solutions(titre: "Comparatifs des solutions", produits: ()) = {
  // Définition fixe des axes
  let axes_fixes = (
    (name: "Maîtrise Données\n& Juridiction", max: 5),
    (name: "Gouvernance", max: 5),
    (name: "Licence & Ouverture", max: 5),
    (name: "Interopérabilité", max: 5),
    (name: "Coût & Support", max: 5),
    (name: "Pérennité & Sobriété", max: 5),
  )

  echarm.render(width: 100%, height: 100%, options: (
    title: (
      text: titre,
      left: "center",
      textStyle: (fontSize: 18, fontWeight: "bold"),
    ),
    legend: (
      top: "10%",
      data: produits.map(p => p.name),
    ),
    radar: (
      indicator: axes_fixes,
      shape: "circle",
      radius: "60%",
      splitArea: ("show": false),
    ),
    series: (
      (
        type: "radar",
        symbol: "none",
        data: produits.map(p => (
          name: p.name,
          value: p.value,
          itemStyle: (color: p.color),
          areaStyle: (opacity: 0.2, color: p.color),
        )),
      ),
    ),
  ))
}
