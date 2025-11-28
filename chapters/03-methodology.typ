// chapters/03-methodologie.typ

#import "../conf.typ": *

= Méthodologie d'évaluation et de notation

Cette section détaille le cadre théorique et les métriques utilisées pour évaluer la résilience numérique des solutions auditées.

== Définition des notions clés

La précision terminologique est critique dans un contexte où le terme "souveraineté" est souvent utilisé comme un argument marketing ("sovereign washing").

=== Logiciel Libre, Open Source et Propriétaire

La nature de la licence détermine le niveau de contrôle réel sur l'outil (les "4 libertés"). L'accès au code est une condition _sine qua non_ de l'auditabilité.

#figure(
  table(
    columns: (1fr, 2fr, 2fr),
    inset: 10pt,
    fill: (_, row) => if calc.odd(row) { luma(240) } else { white },
    align: (col, row) => if col == 0 { left + horizon } else { left + top },
    stroke: none,
    table.header([*Type*], [*Caractéristiques*], [*Impact Souveraineté*]),
    [*Propriétaire*],
    [Code fermé ("Boîte noire"), interdiction de modification, droit d'usage révocable.],
    [#text(fill: red)[*Dépendance totale*]. Audit de sécurité impossible par un tiers de confiance.],

    [*Open Source*],
    [Modèle de développement. Code visible, souvent pragmatique, mais parfois restrictif (Open Core).],
    [#text(fill: orange)[*Transparence partielle*]. Attention aux briques propriétaires cachées.],

    [*Logiciel Libre*],
    [Modèle éthique et juridique. Liberté d'utiliser, étudier, modifier et redistribuer (GPL, MIT, etc.).],
    [#text(fill: green)[*Maîtrise totale*]. Garantie de pérennité (fork possible) et d'indépendance.],
  ),
  caption: [Comparaison des modèles de distribution logicielle],
)

=== Souveraineté Numérique vs Autonomie Stratégique

Il est impératif de distinguer la posture politique de la capacité opérationnelle, distinction soulignée par les travaux récents sur la géopolitique du numérique.

- *Souveraineté Numérique :* Capacité de l'État ou de l'organisation à faire respecter ses droits et sa législation dans le cyberespace. Elle s'oppose à l'extra-territorialité du droit (ex: Cloud Act américain). C'est une notion *juridique*.
- *Autonomie Stratégique :* Capacité à agir librement, à choisir ses dépendances et à ne pas être soumis à la coercition d'un tiers (fournisseur ou état étranger). L'objectif n'est pas l'autarcie, mais la *maîtrise des dépendances critiques*. C'est une notion *opérationnelle*.

L'évaluation qui suit vise donc à mesurer l'*Autonomie Stratégique* de l'organisation à travers le choix de ses outils.

#pagebreak(weak: true)

== Construction de l'Indice d'Autonomie Stratégique et de Souveraineté Numérique (IASSN)

Dans un contexte géopolitique instable, la dépendance technologique constitue un risque critique pour un Opérateur d'Importance Vitale (OIV). Inspiré par les travaux du Cigref @cigref2025, du "Cloud Sovereignty Framework" @eu_cloud_sov de l'UE et du référentiel SecNumCloud @anssi_secnumcloud de l'ANSSI, nous avons construit l'*Indice d'Autonomie Stratégique et de Souveraineté Numérique (IASSN)*.

Cet indicateur permet d'objectiver le choix des briques logicielles selon six piliers, dépassant la simple analyse fonctionnelle ou financière à court terme.

#figure(
  table(
    columns: (20%, 26%, 26%, 27%),
    inset: 8pt,
    stroke: 0.5pt + luma(200),
    align: left + top,

    // Header
    table.header(
      [*Pilier*],
      [*Critique (1/5)* \ _Risque Bloquant_],
      [*Mitigé (3/5)* \ _Risque Accepté_],
      [*Souverain (5/5)* \ _Cible_],
    ),

    // Row 1: Souveraineté
    table.cell(
      rowspan: 1,
      fill: luma(245),
      [*Maîtrise des données & Juridiction*],
    ),
    [#critical \ Soumis Cloud Act/FISA. Hébergement hors UE. Pas de chiffrement côté client.],
    [#medium \ Hébergement UE via opérateur non souverain (Azure/AWS). Chiffrement partiel.],
    [#sovereign \ Solution UE/FR. Compatible SecNumCloud. Isolation juridique.],

    // Row 2: Gouvernance
    table.cell(rowspan: 1, fill: luma(245), [*Gouvernance*]),
    [#critical \ Éditeur coté, roadmap opaque. Risque rachat élevé.],
    [#medium \ PME UE ou consortium fermé. Transparence partielle.],
    [#sovereign \ Fondation ou coopérative. Gouvernance communautaire.],

    // Row 3: Licence
    table.cell(rowspan: 1, fill: luma(245), [*Licence & Ouverture*]),
    [#critical \ Propriétaire, code fermé. Formats opaques.],
    [#medium \ Open Core (noyau libre + addons fermés). Client Libre mais serveur fermé.],
    [#sovereign \ 100% Libre (GPL/MIT/...). Code auditable sans restriction.],

    // Row 4: Interopérabilité
    table.cell(rowspan: 1, fill: luma(245), [*Interopérabilité*]),
    [#critical \ Formats fermés. API instables. Vendor Lock-in.],
    [#medium \ Standards de marché. API documentée.],
    [#sovereign \ Normes ouvertes. API standardisées. Migrations envisageables. Solution multiplateforme.],

    // Row 5: Coût & Support
    table.cell(rowspan: 1, fill: luma(245), [*Coût & Support*]),
    [#critical \ SaaS captif. Hausse unilatérale des prix.],
    [#medium \ Licence perpétuelle + maintenance. Support semi-ouvert.],
    [#sovereign \ TCO maîtrisé. Marché ouvert de prestataires.],

    // Row 6: Pérennité
    table.cell(rowspan: 1, fill: luma(245), [*Pérennité & Sobriété*]),
    [#critical \ Mono-mainteneur. Dette technique. Financement précaire. Obsolescence programmée.],
    [#medium \ Communauté active. Releases régulières. Financement partiel/non-divers.],
    [#sovereign \ Large communauté. Financements divers. Éco-conçu/rétro-compatible],
  ),
  caption: [Grille d'évaluation de l'Indice de Résilience Numérique],
)

