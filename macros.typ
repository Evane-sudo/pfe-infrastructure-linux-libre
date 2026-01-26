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

// Validates data against a schema. Heavily inspired by JSON-schema (https://json-schema.org/docs).
// Helps ensuring consistency and avoiding errors that are hard to notice.
// Example: #{
//   let schema = (
//     type: dictionary,
//     properties: (
//       answer-to-life: (
//         type: int,
//       ),
//     ),
//   )
//   let valid-data = (
//     answer-to-life: 42,
//   )
//   let invalid-data = (
//     foo: "bar",
//   )
//   validate-schema(schema, valid-data) // success
//   validate-schema(schema, invalid-data) // throws a compilation error
// }
#let validate-schema(schema, data) = {
  // `schema.type` can either be a type or an array of types. We use an if statement to distinguish
  // between the two cases.
  if type(schema.type) == type {
    assert.eq(
      type(data),
      schema.type,
      message: "Schema error: Expected type '"
        + str(schema.type)
        + "', but got '"
        + str(type(data))
        + "'",
    )
  } else {
    assert(
      type(data) in schema.type,
      message: "Schema error: Expected one of types '"
        + repr(schema.type)
        + "', but got '"
        + str(type(data))
        + "'",
    )
  }
  if schema.type == dictionary {
    for (key, sub-schema) in schema.properties {
      assert(key in data, message: "Schema error: Missing required key '" + key + "' in dictionary")
      validate-schema(sub-schema, data.at(key))
    }
  } else if schema.type == int {
    if "minimum" in schema {
      assert(
        data >= schema.minimum,
        message: "Schema error: Value "
          + str(data)
          + " is smaller than minimum "
          + str(schema.minimum),
      )
    }
    if "maximum" in schema {
      assert(
        data <= schema.maximum,
        message: "Schema error: Value "
          + str(data)
          + " is greater than maximum "
          + str(schema.maximum),
      )
    }
  }
}

// The maximum score that any IAS pillar can have.
#let max-ias-pillar-score = 5

#let ias-score-schema = (
  type: (int, float),
  minimum: 0,
  maximum: max-ias-pillar-score,
)

#let product-schema = (
  type: dictionary,
  properties: (
    name: (type: str),
    vendor: (type: str),
    origin: (type: str),
    license: (type: str),
    business-model: (type: str),
    ias: (
      type: dictionary,
      properties: (
        pillars: (
          type: dictionary,
          properties: (
            jurisdiction: ias-score-schema,
            governance: ias-score-schema,
            openness: ias-score-schema,
            interoperability: ias-score-schema,
            support: ias-score-schema,
            sustainability: ias-score-schema,
          ),
        ),
      ),
    ),
  ),
)

// Computes that global IAS score from each individual IAS pillar score. The argument `ias` must
// come from an object that has been validated with the function `make-product()`.
#let ias-global-score(ias) = {
  let pillar-scores = ias.pillars.values()
  let percentage = pillar-scores.sum() * 100 / (pillar-scores.len() * max-ias-pillar-score)
  return calc.round(percentage)
}

// Validates the schema of a product, then adds properties to it (such as the global IAS score).
#let make-product(product) = {
  validate-schema(product-schema, product)
  product.ias += (score: ias-global-score(product.ias))
  return product
}

#let ias-details-schema = (
  type: dictionary,
  properties: (
    jurisdiction: (type: (str, content)),
    governance: (type: (str, content)),
    openness: (type: (str, content)),
    interoperability: (type: (str, content)),
    support: (type: (str, content)),
    sustainability: (type: (str, content)),
  ),
)

// The argument `product` must have been validated with the function `make-product()`.
#let product-fact-sheet(product, details: (), analysis: "") = {
  validate-schema(ias-details-schema, details)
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
        [#text(fill: primary-color, weight: "bold", size: 12pt, product.name)],
        score-badge(product.ias.score),
      )

      *Éditeur :* #product.vendor \
      *Origine :* #product.origin \
      *Licence :* #product.license \
      *Modèle Économique :* #product.business-model

      #line(length: 100%, stroke: 0.5pt + luma(200))

      *Analyse IAS :*
      #let pillars = product.ias.pillars
      - *Maîtrise des données & juridiction (#pillars.jurisdiction/#max-ias-pillar-score) :*
        #details.jurisdiction
      - *Gouvernance (#pillars.governance/#max-ias-pillar-score) :* #details.governance
      - *Licence & ouverture (#pillars.openness/#max-ias-pillar-score) :* #details.openness
      - *Interopérabilité & réversibilité (#pillars.interoperability/#max-ias-pillar-score) :*
        #details.interoperability
      - *Coût & support (#pillars.support/#max-ias-pillar-score) :* #details.support
      - *Pérennité & sobriété (#pillars.sustainability/#max-ias-pillar-score) :*
        #details.sustainability

      #v(0.5em)
      #text(style: "italic", analysis)
    ],
  )
}

// The elements of the argument `products` must have been validated with the function
// `make-product()`.
#let products-radar-comparison(products, title: "Comparatif des solutions") = {
  // We start by sorting products by descending IAS score. We do this because the higher a product's
  // score, the larger its canvas will be on the radar chart. We want to render bigger canvas first,
  // and overlay the smaller ones on top, because it looks better in terms of color.
  products = products.sorted(key: p => p.ias.score, by: (l, r) => l >= r)

  // We assign a color to each product. If there are more products than available colors, multiple
  // products will end up with the same color.
  let colors = ("#2ecc71", "#ff0000", "#3498db", "#d946ef")
  for i in range(products.len()) {
    products.at(i) += (color: colors.at(calc.rem(i, colors.len())))
  }

  let pillar-names = (
    "Maîtrise Données\n& juridiction",
    "Gouvernance",
    "Licence & ouverture",
    "Interopérabilité & réversibilité",
    "Coût & support",
    "Pérennité & sobriété",
  )
  let radar-indicator = pillar-names.map(name => (name: name, max: max-ias-pillar-score))
  radar-indicator.at(0) += (
    axisLabel: (
      "show": true,
      fontSize: 10,
      color: "#333333",
      showMaxLabel: true,
    ),
  )

  figure(
    echarm.render(width: 100%, height: 400pt, options: (
      legend: (
        top: "0%",
        data: products.map(p => p.name),
      ),
      radar: (
        indicator: radar-indicator,
        shape: "circle",
        radius: "60%",
        splitNumber: 5,
        splitArea: ("show": false),
      ),
      series: (
        (
          type: "radar",
          symbol: "none",
          data: products.map(p => (
            name: p.name,
            value: p.ias.pillars.values(),
            itemStyle: (color: p.color),
            areaStyle: (opacity: 0.2, color: p.color),
          )),
        )
      ),
    )),
    caption: title,
  )
}
