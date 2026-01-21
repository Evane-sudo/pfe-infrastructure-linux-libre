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
  set text(font: "EDF 2020", fill: secondary-color, lang: "fr", size: 11pt)
  set par(justify: true)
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
    )[Cette étude est un livrable du projet de fin d'études de six étudiants de
      l'#link("https://ece.fr")[ECE], sous le pilotage d'#link("https://edf.fr")[EDF], au bénéfice de
      d'EDF ; sa publication se fait dans le cadre de ce partenariat.]

    #line(length: 50%, stroke: 0.5pt + gray)
    #image("assets/cc-by-sa.svg", width: 5cm)
    #v(1em)
    #text()[
      Mise à disposition selon les termes de la \
      #link(
        "https://creativecommons.org/licenses/by-sa/4.0/deed.fr",
      )[*Licence Creative Commons Attribution - Partage dans les Mêmes Conditions*]
    ]
    #v(0.5em)
    // Insertion de l'image (ajustez la largeur si nécessaire)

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
  let color = if val < 50 { rgb("#d32f2f") } else if val < 70 {
    rgb("#f57c00")
  } else { rgb("#388e3c") }
  box(
    fill: color.lighten(90%),
    stroke: 1pt + color,
    inset: (x: 6pt, y: 3pt),
    radius: 4pt,
    baseline: 20%,
  )[
    #text(fill: color, weight: "bold")[IAS : #val / 100]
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

      *Analyse IAS :*
      #details

      #v(0.5em)
      #text(style: "italic")[#analysis]
    ],
  )
}

#let crit_style(color) = (
  rect.with(
    fill: color.lighten(80%),
    stroke: 0.5pt + color,
    inset: 5pt,
    radius: 3pt,
  )
)

#let score_0 = rgb("#b42b2b") // Rouge
#let score_1 = rgb("#e67e22") // Orange
#let score_3 = rgb("#f1c40f") // Jaune
#let score_5 = rgb("#27ae60") // Vert

#let pillar_box(title, objective, body) = {
  block(width: 100%, breakable: true, {
    rect(
      fill: luma(240),
      width: 100%,
      stroke: (bottom: 1pt + luma(150)),
      inset: 10pt,
    )[
      #text(size: 14pt, weight: "bold")[#title] \
      #text(size: 10pt, style: "italic", fill: luma(100))[#objective]
    ]
    body
    v(20pt)
  })
}

#let criteria_table(id, name, desc, s0, s1, s3, s5) = {
  stack(
    dir: ttb,
    spacing: 5pt,
    block(inset: (left: 10pt, top: 8pt))[
      #text(weight: "bold")[#id : #name] \
      #text(size: 9pt, fill: luma(80))[#desc]
    ],
    table(
      columns: (1fr, 1fr, 1fr, 1fr),
      stroke: 0.5pt + luma(220),
      inset: 8pt,
      fill: (x, y) => if x == 0 { score_0.lighten(90%) } else if x == 1 {
        score_1.lighten(90%)
      } else if x == 2 { score_3.lighten(90%) } else { score_5.lighten(90%) },
      [*0 - Non-Autonome*],
      [*1 - Risque Élevé*],
      [*3 - Risque Mitigé*],
      [*5 - Contrôlé*],

      [#text(size: 8.5pt)[#s0]],
      [#text(size: 8.5pt)[#s1]],
      [#text(size: 8.5pt)[#s3]],
      [#text(size: 8.5pt)[#s5]],
    ),
  )
}

#import "@preview/echarm:0.3.1"

#let radar_solutions(
  titre: "Comparatif des solutions",
  produits: (),
  label: none,
) = {
  let axes_fixes = (
    (
      name: "Maîtrise Données\n& Juridiction",
      max: 5,
      axisLabel: (
        "show": true,
        fontSize: 10,
        color: "#333333",
        showMaxLabel: true,
      ),
    ),
    (name: "Gouvernance", max: 5),
    (name: "Licence & Ouverture", max: 5),
    (name: "Interopérabilité", max: 5),
    (name: "Coût & Support", max: 5),
    (name: "Pérennité & Sobriété", max: 5),
  )

  (
    figure(
      echarm.render(width: 100%, height: 400pt, options: (
        legend: (
          top: "0%",
          data: produits.map(p => p.name),
        ),
        radar: (
          indicator: axes_fixes,
          shape: "circle",
          radius: "60%",
          splitNumber: 5,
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
          )
        ),
      )),
      caption: titre,
    )
      + label
  )
}
