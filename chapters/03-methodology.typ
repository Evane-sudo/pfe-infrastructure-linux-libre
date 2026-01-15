// chapters/03-methodologie.typ

#import "../conf.typ": *

= Méthodologie d'évaluation et de notation

Cette section détaille le cadre théorique et les métriques utilisées pour évaluer l'autonomie stratégique numérique des solutions auditées.

== Définition des notions clés

La précision terminologique est critique dans un contexte où le terme "souveraineté" est de plus en plus souvent utilisé comme un argument marketing ("sovereign washing" @tuta).

=== Logiciel Libre, Open Source et Propriétaire

Chaque logiciel est publié accompagné d'une licence, la nature de la licence détermine le niveau de contrôle réel sur l'outil (les "4 libertés"). L'accès au code est une condition _sine qua non_ de l'auditabilité.

#figure(
  table(
    columns: (1fr, 2fr, 2fr),
    inset: 10pt,
    fill: (_, row) => if calc.odd(row) { luma(240) } else { white },
    align: (col, row) => if col == 0 { left + horizon } else { left + top },
    stroke: none,
    table.header([*Type*], [*Caractéristiques*], [*Impact*]),
    [*Propriétaire*],
    [Code fermé ("Boîte noire"), interdiction de modification, droit d'usage révocable.],
    [#text(fill: red)[*Dépendance totale*]. Audit de sécurité impossible par un tiers de confiance.],

    [*Open Source*],
    [Modèle de développement. Code visible, souvent pragmatique, mais parfois restrictif (Open Core).],
    [#text(fill: orange)[*Transparence partielle*]. Des briques propriétaires peuvent être cachées. Ce mode ne permet pas de garantir la pérennité d'accès et d'utilisation du logiciel.],

    [*Logiciel Libre*],
    [Approche philosophique Liberté d'utiliser, étudier, modifier et redistribuer.],
    [#text(fill: green)[*Maîtrise totale*]. Garantie de pérennité (fork possible) et d'indépendance.],
  ),
  caption: [Comparaison des modèles de distribution logicielle],
)

=== Souveraineté Numérique et Autonomie Stratégique

Il est impératif de distinguer la posture politique de la capacité opérationnelle, distinction soulignée par les travaux récents sur la géopolitique du numérique @coelho_livre.

- *Souveraineté Numérique :* Capacité de l'État ou de l'organisation à faire respecter ses droits et sa législation dans le cyberespace. Elle s'oppose à l'extra-territorialité du droit (ex: Cloud Act @cloud_act). C'est une notion juridique.
- *Autonomie Stratégique :* Capacité à agir librement, à choisir ses dépendances et à ne pas être soumis à la coercition d'un tiers (fournisseur ou état étranger). L'objectif n'est pas l'autarcie, mais la maîtrise des dépendances critiques. C'est une notion opérationnelle.

L'évaluation qui suit vise donc à mesurer l'*Autonomie Stratégique* de l'organisation à travers le choix de ses outils numériques afin d'assurer une maîtrise des dépendances critiques.

#pagebreak(weak: true)

== Construction de l'Indice d'Autonomie Stratégique (IAS)

Dans un contexte géopolitique instable, la dépendance technologique constitue un risque critique pour un Opérateur d'Importance Vitale (OIV). Inspiré par les travaux du Cigref @cigref2025, du "Cloud Sovereignty Framework" @eu_cloud_sov de l'UE et du référentiel SecNumCloud @anssi_secnumcloud de l'ANSSI, nous avons construit l'*Indice d'Autonomie Stratégique (IAS)*.

Cet indicateur permet d'objectiver le choix des briques logicielles selon six piliers, dépassant la simple analyse fonctionnelle ou financière.

Nous avons fait le choix méthodologique d'une échelle discrète, interdisant les notes intermédiaires (comme 2 ou 4) lors de l'évaluation unitaire des critères. Ce parti pris répond à trois objectifs stratégiques :

- Forcer la décision : Cette contrainte oblige l'auditeur à trancher.

- Valoriser les sauts qualitatifs : L'échelle 0-1-3-5 permet de pondérer plus lourdement les progrès qu'une échelle linéaire classique. Le passage du statut "Risque Élévé" (1) au statut "Risque Mitigé" (3) représente un saut de maturité majeur qui mérite d'être mathématiquement valorisé.

- Garantir la nuance finale : Si l'évaluation de chaque pilier est stricte ("en escalier"), la note globale de la solution (la moyenne des 6 piliers) offre, elle, une finesse de lecture sur 100. Par exemple, une note finale de 90/100 est immédiatement interprétable comme un score d'excellence, tout en étant le fruit d'une évaluation rigoureuse et sans concession sur les critères de fond.

== Les 6 Piliers de la Résilience Numérique

L'évaluation de chaque solution logicielle (OS, Bureautique, EDR, etc.) repose sur l'analyse croisée de six piliers fondamentaux :

+ Maîtrise des Données & Juridiction
+ Gouvernance
+ Licence & Ouverture
+ Interopérabilité
+ Coût & Support
+ Pérennité & Sobriété

// --- Configuration des styles ---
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

// --- CONTENU DU RÉFÉRENTIEL ---
#pillar_box(
  "AS1 : Maîtrise des données et juridiction",
  "Objectif : Évaluer l'exposition aux lois extra-européennes et le contrôle technique sur les données.",
  {
    criteria_table(
      "AS1-1",
      "Nationalité de l'éditeur",
      "Analyse de l'influence de juridictions tierces (ex: Cloud Act, FISA).",
      "Soumis FISA / Cloud Act. Siège hors UE.",
      "Siège hors UE.",
      "Siège en UE.",
      "Siège en France.",
    )
    criteria_table(
      "AS1-2",
      "Localisation de l'hébergement",
      "Pays où les serveurs sont situés.",
      "Hors UE.",
      "En UE via Hyperscaler non-souverain. (GCP/Azure/AWS)",
      "Hébergeur UE souverain (non certifié).",
      "Localisé France/UE. Certifié SecNumCloud.",
    )
    criteria_table(
      "AS1-3",
      "Niveau de chiffrement",
      "Présence de chiffrement de bout en bout ou Zero-Knowledge.",
      "Aucun ou chiffrement en transit.",
      "Chiffrement au repos, clés chez l'hébergeur.",
      "BYOK : Les clés sont gérés par le client.",
      "Zero-Knowledge / E2EE technique.",
    )
  },
)

#pillar_box(
  "AS2 : Gouvernance",
  "Objectif : Évaluer la stabilité de l'éditeur et l'influence de l'utilisateur sur le futur du produit.",
  {
    criteria_table(
      "AS2-1",
      "Structure juridique de l'éditeur",
      "Évalue la structure juridique développant et maintenant le produit.",
      "Société cotée en bourse.",
      "PME ou consortium fermé.",
      "Acteur indépendant.",
      "Fondation ou coopérative sans but lucratif.",
    )
    criteria_table(
      "AS2-2",
      "Transparence de la Roadmap",
      "Capacité pour l'utilisateur de consulter et d'influencer les évolutions.",
      "Opaque. Évolutions subies.",
      "Roadmap marketing floue.",
      "Publique mais décidée unilatéralement.",
      "Gouvernance communautaire / co-construction.",
    )
    criteria_table(
      "AS2-3",
      "Souveraineté de l'actionnariat et contrôle",
      "Analyse de l'origine des capitaux et des droits de vote pour identifier les risques d'ingérence.",
      "Contrôle majoritaire par des entités extra-UE.",
      "Influence significative ou minorité de blocage hors-UE.",
      "Actionnariat majoritairement européen mais sans protection contre un rachat.",
      "Capital 100% souverain ou verrouillé (Fondation, État, ou capital distribué).",
    )
  },
)

// --- PILLIER AS3 : LICENCE & OUVERTURE ---
#pillar_box(
  "AS3 : Licence & Ouverture",
  "Objectif : Évaluer le droit d'usage, d'audit et de modification du code source.",
  {
    criteria_table(
      "AS3-1",
      "Nature de la licence",
      "Type de contrat régissant l'usage et la modification (Propriétaire, Open Core, ou Libre).",
      "Propriétaire fermée sans droit de modification.",
      "Open Core : cœur libre, mais fonctions vitales/sécurité fermées.",
      "Open Source",
      "Logiciel Libre",
    )
    criteria_table(
      "AS3-2",
      "Accessibilité du code source",
      "Disponibilité du source code pour audit de sécurité ou correction de bugs.",
      "Code secret. Audit impossible par des tiers.",
      "Code accessible uniquement sous accord de confidentialité (NDA).",
      "Code consultable après autorisation.",
      "Code source public, auditable et téléchargeable.",
    )
    criteria_table(
      "AS3-3",
      "Liberté de redistribution et de fork",
      "Possibilité de forker ou de redistribuer la solution en cas d'arrêt de l'éditeur.",
      "Interdiction stricte de copier, redistribuer ou maintenir.",
      "Redistribution limitée à un cadre contractuel ou interne strict.",
      "Droit de Fork autorisé mais restreint par la marque ou brevets.",
      "Droit de Fork total : autonomie garantie si l'éditeur disparaît.",
    )
  },
)

// --- PILLIER AS4 : INTEROPÉRABILITÉ & RÉVERSIBILITÉ ---
#pillar_box(
  "AS4 : Interopérabilité & Réversibilité",
  "Objectif : Éviter l'enfermement propriétaire et garantir la fluidité des données.",
  {
    criteria_table(
      "AS4-1",
      "Standards de données",
      "Utilisation de formats ouverts et documentés pour l'import/export de données (ex: JSON, XML, ODF).",
      "Formats propriétaires fermés. Lecture impossible sans le logiciel.",
      "Export limité à des formats pauvres (PDF, CSV mal structuré).",
      "Formats ouverts structurés et documentés (JSON, SQL, XML).",
      "Normes internationales natives (ODF, IFC, ISO) garantissant la pérennité.",
    )
    criteria_table(
      "AS4-2",
      "Qualité des API",
      "Disponibilité d'API documentées et stables pour l'automatisation et l'interconnexion.",
      "Aucune API disponible (saisie manuelle ou scraping requis).",
      "API privée, instable ou soumise à une facturation prohibitive.",
      "API REST documentée couvrant les fonctions principales.",
      "API stable, exhaustive et gratuite d'usage.",
    )
    criteria_table(
      "AS4-3",
      "Multi-plateforme",
      "Capacité à s'exécuter sur différents environnements sans dépendance exclusive.",
      "Verrouillage sur un OS spécifique (ex: Windows Only).",
      "Dépendance à un moteur ou runtime propriétaire spécifique.",
      "Multi-OS via conteneurisation ou clients natifs distincts.",
      "Agnostique : Client universel.",
    )
    criteria_table(
      "AS4-4",
      "Facilité de réversibilité",
      "Existence d'une procédure outillée et documentée pour exporter l'intégralité des données.",
      "Données 'otages'. Aucun export global possible.",
      "Export complexe nécessitant un développement technique (ETL).",
      "Procédure d'export complète mais manuelle et chronophage.",
      "Réversibilité automatisée (Données + Métadonnées).",
    )
  },
)

// --- PILLIER AS5 : COÛT & SUPPORT ---
#pillar_box(
  "AS5 : Coût & Support",
  "Objectif : Garantir la maîtrise financière et l'existence d'un écosystème de services indépendant.",
  {
    criteria_table(
      "AS5-1",
      "Modèle de facturation",
      "Prédictibilité des coûts et absence de frais cachés ou de sortie.",
      "SaaS captif avec métriques imprévisibles et frais de sortie.",
      "Abonnement avec historique de hausses unilatérales fréquentes.",
      "Licence perpétuelle ou abonnement avec prix fixe contractuel.",
      "TCO maîtrisé. Modèle stable sans frais de sortie ni captivité.",
    )
    criteria_table(
      "AS5-2",
      "Ouverture de l'écosystème de support",
      "Possibilité de faire appel à des prestataires tiers ou maintenance interne.",
      "Monopole exclusif de l'éditeur sur le support et la maintenance.",
      "Réseau de partenaires restreint et strictement contrôlé par l'éditeur.",
      "Plusieurs prestataires certifiés en concurrence sur le marché.",
      "Marché ouvert : toute ESN peut maintenir la solution (code/doc libres).",
    )
    criteria_table(
      "AS5-3",
      "Expertise & Documentation",
      "Disponibilité d'un écosystème d'experts et de documentations publiques.",
      "Expertise 'boîte noire'. Documentation inexistante ou secrète.",
      "Documentation sommaire, souvent obsolète ou uniquement en anglais.",
      "Documentation technique complète mais réservée aux clients payants.",
      "Wiki, tutoriels et docs publics. Communauté d'entraide active.",
    )
  },
)

// --- PILLIER AS6 : PÉRENNITÉ & SOBRIÉTÉ ---
#pillar_box(
  "AS6 : Pérennité & Sobriété",
  "Objectif : Assurer la survie à long terme de la solution et minimiser son impact environnemental.",
  {
    criteria_table(
      "AS6-1",
      "Dynamisme de l'écosystème",
      "Nombre de contributeurs actifs et fréquence des mises à jour de l'outil.",
      "Projet moribond ou abandonné. Aucune mise à jour de sécurité.",
      "Développement assuré par un seul individu.",
      "Contributeurs actifs avec des cycles de release réguliers.",
      "Écosystème massif : pluralité d'acteurs contribuant au produit.",
    )
    criteria_table(
      "AS6-2",
      "Diversité du financement",
      "Stabilité économique et dépendance financière du projet.",
      "Dépendance critique à un seul donateur ou un seul gros client.",
      "Financement par dette ou capital-risque à court terme (risque pivot).",
      "Modèle économique diversifié (services, licences, fondations).",
      "Financement pérenne, distribué et indépendant d'un seul acteur.",
    )
    criteria_table(
      "AS6-3",
      "Éco-conception",
      "Consommation de ressources et optimisation du code.",
      "Logiciel peu optimisé.",
      "Aucune optimisation. Consommation énergétique élevée.",
      "Code optimisé pour les environnements virtualisés classiques.",
      "Éco-conçu : faible empreinte.",
    )
    criteria_table(
      "AS6-4",
      "Rétro-compatibilité",
      "Capacité à fonctionner sur du matériel ancien ou avec des versions précédentes.",
      "Obsolescence programmée. Ruptures de compatibilité systématiques.",
      "Support des versions précédentes limité à une durée très courte.",
      "Support Long Terme (LTS) garanti sur 2 à 3 ans.",
      "Continuité garantie",
    )
  },
)
