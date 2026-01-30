#import "layout.typ": *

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
#let medium = score-badge("3/5", rgb("#f39c12")) // Orange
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
        [#text(fill: primary-color, weight: "bold", size: 12pt)[#name]], score-badge(iassn-score),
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
      [*0 - Non-Autonome*], [*1 - Risque Élevé*], [*3 - Risque Mitigé*], [*5 - Contrôlé*],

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
      name: "AS1 | Maîtrise Données & Juridiction\n",
      max: 5,
      axisLabel: (
        "show": true,
        fontSize: 10,
        color: "#333333",
        showMaxLabel: true,
      ),
    ),
    (name: "AS2 | Gouvernance", max: 5),
    (name: "AS3 | Licence & Ouverture", max: 5),
    (name: "AS4 | Interopérabilité & Réversibilité", max: 5),
    (name: "AS5 | Coût & Support", max: 5),
    (name: "AS6 | Pérennité & Sobriété", max: 5),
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
          radius: "56%",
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
