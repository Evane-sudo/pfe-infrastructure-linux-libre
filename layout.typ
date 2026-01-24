#import "@preview/glossarium:0.5.10": make-glossary, register-glossary, print-glossary, gls, glspl
#import "./data/glossary.typ" : glossary-entries

// Définition des variables globales (Couleurs, etc.)
#let primary-color = rgb("#1057C8") // Bleu institutionnel/Souverain
#let secondary-color = rgb("#333333")
#let accent-color = rgb("#E63946")

// Fonction principale pour initialiser le document
#let project(
  title: "",
  subtitle: "",
  authors: (),
  version: "1.0",
  date: none,
  description: "",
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
          align(left)[#title],
          align(right)[#date.display("[day] [month repr:long] [year]") | v#version],
        )
        line(length: 100%, stroke: 0.5pt + gray)
      }
    },
  )

  // 3. Configuration du texte
  set text(font: "EDF 2020", fill: secondary-color, lang: "fr", size: 11pt)
  set par(justify: true)
  show math.equation: set text(weight: 400)
  show link: underline
  // Initialisation du glossaire
  show: make-glossary
  register-glossary(glossary-entries)

  // 4. Configuration des titres
  set heading(numbering: "1.1.")
  show heading: it => {
    set text(fill: primary-color, weight: "bold")
    if it.level == 1 {
      pagebreak(weak: true)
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
      #text(
        font: "EDF 2020 Soft",
        size: 24pt,
        weight: "bold",
        fill: primary-color,
      )[#title]
      #v(1em)
      #text(font: "EDF 2020 Soft", size: 16pt, fill: secondary-color)[#subtitle]
    ]

    #v(2em)

    #line(length: 50%, stroke: 0.5pt + gray)
    #text(
      size: 12pt,
      description,
    )

    #line(length: 50%, stroke: 0.5pt + gray)
    #image("assets/cc-by-sa.svg", width: 5cm)
    #v(1em)
    #text()[
      Mise à disposition selon les termes de la \
      #link(
        "https://creativecommons.org/licenses/by-sa/4.0/deed.fr",
      )[*Licence Creative Commons Attribution - Partage dans les Mêmes Conditions*]
    ]

    #v(2fr)

    #text(size: 12pt)[
      *Auteurs :* \
      #authors.join(", ")
    ]

    #v(1em)
    #text(size: 11pt, date.display("[day] [month repr:long] [year]"))
  ]

  pagebreak()

  // --- Table des matières ---
  outline(depth: 3, indent: auto)
  pagebreak()

  // --- Corps du document ---
  body

  heading(level: 1, numbering: none)[Glossaire]
  print-glossary(glossary-entries)

  bibliography("data/references.bib", title: "Bibliographie", style: "ieee")
}
