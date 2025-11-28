#import "../conf.typ": *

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

= Analyse comparative des alternatives

== Solution de gestion des configurations et des politiques du parc

Dans le cadre de la transition des postes d'administration et des serveurs vers un écosystème Linux, l'abandon des outils Microsoft (MECM/SCCM, Intune) nécessite l'adoption de solutions "Infrastructure as Code" (IaC).

Cette section évalue trois solutions majeures du marché : *Ansible*, *Puppet* et *Rudder*, à l'aune de l'Indice d'Autonomie Stratégique.

=== Ansible

Ansible est la solution la plus répandue pour l'automatisation. Elle fonctionne sans agent (via SSH).

#fact-sheet(
  "Ansible (Red Hat / IBM)",
  "États-Unis 🇺🇸",
  "GPLv3 (ansible-core) / Propriétaire (Ansible Automation Platform)",
  "Support Enterprise disponible",
  4.3,
  [
    - *Données (5/5)* : 100 % auto-hébergeable. Aucune dépendance cloud. Aucune télémétrie obligatoire.
    - *Gouvernance (1/5)* : Projet piloté par Red Hat (IBM). Décisions stratégiques centralisées. Risque lié à un éditeur américain coté en bourse.
    - *Licence (5/5)* : ansible-core est entièrement libre (GPLv3).
    - *Interopérabilité (5/5)* : Basé sur YAML et Python. Standard ouvert, formats stables, absence de verrouillage technique.
    - *Coût (5/5)* : ansible-core + AWX gratuits. Le support Red Hat est onéreux (subscription par nœud).
    - *Pérennité (5/5)* : Immense communauté, quasi-standard du marché.
  ],
  "Ansible est technologiquement robuste, largement adopté et entièrement libre dans son cœur (ansible-core). Toutefois, la dépendance à un éditeur américain (IBM) et l’existence d’une offre Enterprise propriétaire (Automation Platform) introduisent un risque stratégique ou juridique. L’usage de la version communautaire supprime le risque économique mais réduit le niveau de support contractuel.",
)

=== Puppet Enterprise

Puppet est une solution basée sur des agents installés sur les machines.

#fact-sheet(
  "Puppet (Perforce Software)",
  "États-Unis 🇺🇸",
  "Apache 2.0 (Puppet Open Source) / Propriétaire (Puppet Enterprise)",
  "Support Entreprise. Modèle souscription par nœud (PE).",
  3,
  [
    - *Données (5/5) :* Entièrement auto-hébergeable. Aucun service cloud imposé.
    - *Gouvernance (1/5) :* Perforce (fonds privé US). Roadmap peu transparente depuis le rachat. Orientation produit dictée par le private equity.
    - *Licence (3/5) :* Open Core :
      - *Puppet Open Source* = Apache 2.0, totalement libre.
      - *Puppet Enterprise* = fonctionnalités propriétaires (RBAC avancé, orchestrations, console graphique, Compliance, Node Graph, API étendues).
    - *Interopérabilité (3/5) :* Langage spécifique (Puppet Language). Standard ouvert, mais compétences rares et migrations complexes (lock-in de compétence).
    - *Coût (3/5) :* Offre Enterprise coûteuse, modèle par nœud parfois difficile à anticiper. Version open source gratuite mais sans support officiel.
    - *Pérennité (3/5) :* Base installée large, projet mature. Cependant ralentissement de l’innovation et perte de parts de marché face à Ansible.
  ],
  "Puppet reste une solution de configuration déclarative très robuste, adaptée aux environnements critiques. Cependant, son indice IASSN est affaibli par une gouvernance private equity opaque, une dépendance technologique forte à son langage de programmation, et un modèle Open Core qui limite certaines fonctionnalités aux offres propriétaires.",
)


=== Rudder

Rudder est une solution française de "Continuous Configuration", conçue spécifiquement pour l'audit et la conformité. Elle combine un agent léger (basé sur CFEngine) et une interface de gestion centrale.

#fact-sheet(
  "Rudder (Normation)",
  "France / Union Européenne 🇫🇷 🇪🇺",
  "GPLv3 (100% Libre pour le serveur, l’UI et l’agent)",
  "Souscription Support & Services.",
  4.3,
  [
    - *Données (5/5)* : Éditeur français, déploiement On-Premise. Données sous juridiction française/UE. Aucun hébergement ni télémétrie imposée. Conformité RGPD et non-soumission au Cloud Act.
    - *Gouvernance (3/5)* : PME française indépendante. Gouvernance claire et orientée communauté. Roadmap publique et échanges actifs. Reste toutefois moins structurée qu’un consortium/fondation.
    - *Licence (5/5)* : Solution entièrement libre (GPLv3). Aucun composant Enterprise fermé. Le modèle économique repose uniquement sur le support, l’expertise et les services → pas d’Open Core.
    - *Interopérabilité (5/5)* : API REST complète, normes de sécurité (CIS, ANSSI) intégrées dans les politiques, agents multiplateformes (Linux/Unix/Windows). Format déclaratif ouvert, absence de vendor lock-in.
    - *Coût (5/5)* : Logiciel libre gratuit + coût raisonnable pour le support premium. Modèle prévisible (pas de licence par nœud propriétaire).
    - *Pérennité (3/5)* : Projet actif depuis plus de 10 ans, maintenu de façon continue. Communauté plus restreinte qu’Ansible mais stable. Visibilité forte dans les environnements réglementés (OIV/OSE).
  ],
  "Rudder combine une architecture 100% libre, une gouvernance européenne et un modèle non-opencore, ce qui en fait l’outil le plus aligné avec les exigences de souveraineté d’un OIV. Son orientation sécurité (audit continu, contrôle de conformité, remédiation automatique) justifie son classement élevé dans l’indice IASSN.",
)

=== Synthèse et Recommandation

L'analyse IASSN met en évidence une fracture nette entre Puppet et le reste.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Ansible*], [*Puppet*], [*Rudder*]),
    table.hline(stroke: 0.5pt + black),
    [*IASSN Global*], score-badge(4.3), score-badge(3), score-badge(4.3),
    [*Juridiction*], [🇺🇸 US], [🇺🇸 US], [🇪🇺 EU],
    [*Approche*], [Push & Pull (SSH)], [Pull (Agent)], [Push & Pull],
  ),
  caption: [Comparatif synthétique des scores IASSN],
)

*Recommandation :* Pour un Opérateur d'Importance Vitale, l'usage d'*Ansible* reste pertinent pour l'orchestration et la configuration d'un parc informatique grâce à sa standardisation. Cependant, en terme de *Maintien en Condition de Sécurité (MCS)*, *Rudder* semble également pertinent, c'est une piste à étudier.

#import "@preview/echarm:0.3.1"

#echarm.render(width: 100%, height: 100%, options: (
  title: (
    text: "Comparatif des solutions de configuration des postes",
    left: "center",
    top: "2%",
    textStyle: (
      fontSize: 18,
      fontWeight: "bold",
    ),
  ),
  legend: (
    top: "10%",
    right: "2%",
    orient: "vertical",
    data: ("MECM", "Rudder", "Ansible"),
  ),
  radar: (
    shape: "circle",
    radius: "60%",
    indicator: (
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
    ),
    splitLine: (
      lineStyle: (
        color: "#999999",
        type: "solid",
      ),
    ),
    splitArea: (
      "show": false,
    ),
    axisLine: (
      lineStyle: (
        color: "#999999",
      ),
    ),
  ),
  series: (
    (
      name: "Comparatif solution de configuration des postes",
      type: "radar",
      symbol: "none",
      data: (
        (
          name: "Ansible",
          value: (5, 1, 5, 5, 5, 5),
          itemStyle: (color: "#2ecc71"),
          areaStyle: (opacity: 0.3, color: "#2ecc71"),
        ),
        (
          name: "Rudder",
          value: (5, 3, 5, 5, 5, 3),
          itemStyle: (color: "#3498db"),
          areaStyle: (opacity: 0.3, color: "#3498db"),
        ),
        (
          name: "MECM",
          value: (1, 1, 1, 3, 1, 5),
          itemStyle: (color: "#d946ef"),
          areaStyle: (opacity: 0.3, color: "#d946ef"),
        ),
      ),
    )
  ),
))
