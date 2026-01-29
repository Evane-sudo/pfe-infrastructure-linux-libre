#import "../macros.typ": *

== Brique fonctionnelle : Sécurité des Endpoints (EDR/XDR)

Cette section analyse les solutions de détection et de réponse aux incidents (@EDR/XDR). L'objectif
est de remplacer des solutions propriétaires comme Microsoft Defender ou CrowdStrike par une
solution assurant une télémétrie transparente et une maîtrise totale des données.

L'analyse se base sur la capacité des outils à répondre aux fonctions principales (FIM, détection
comportementale, réponse active) tout en respectant les contraintes de ressources et de
compatibilité Linux.

=== Wazuh

Wazuh est une plateforme de sécurité unifiée (XDR/SIEM) née d'un fork d'OSSEC. C'est le standard de
facto de l'Open Source.

#fact-sheet(
  "Wazuh",
  "International / USA (Siège) 🇺🇸",
  "GPLv2 (100% Libre)",
  "Communautaire. Support pro disponible.",
  80,
  [
    - *Données (3,33/5)* : Architecture On-Premise totale. L'organisation possède toute la chaîne,
      de l'agent au stockage. Aucune télémétrie sortante.
    - *Gouvernance (1,66/5)* : Piloté par Wazuh Inc (USA). Bien que le code soit ouvert, la
      gouvernance reste privée.
    - *Licence (5/5)* : GPLv2. Logiciel libre strict. Toutes les fonctionnalités (même Enterprise)
      sont incluses.
    - *Interopérabilité (4,5/5)* : Utilise JSON et une API REST complète. Intégration aisée avec
      TheHive, Cortex, Grafana.
    - *Coût (5/5)* : Licence 0€. Modèle économique basé sur le service. @TCO maîtrisé.
    - *Pérennité (4,5/5)* : Communauté massive, releases fréquentes. Risque technologique nul.
  ],
  "Wazuh représente le choix rationnel pour concilier sécurité avancée et souveraineté. Sa note de 80/100 reflète une adéquation quasi-parfaite, ne concédant des points que sur la nationalité US de l'entité support, risque mitigé par la licence GPLv2 qui sanctuarise le code.",
)

=== HarfangLab

HarfangLab est un @EDR français certifié par l'ANSSI, conçu pour l'excellence technique et une
faible empreinte en ressource mémoire et CPU.

#fact-sheet(
  "HarfangLab",
  "France 🇫🇷",
  "Propriétaire",
  "Commercial (Abonnement)",
  57.5,
  [
    - *Données (5/5)* : Société de droit français. Hébergement On-Premise ou Cloud SecNumCloud.
      Immunité au Cloud Act.
    - *Gouvernance (3/5)* : PME européenne indépendante. Roadmap claire mais gouvernance privée.
    - *Licence (0/5)* : Code fermé. L'audit complet est impossible sans accord spécifique. Pas de
      libertés logicielles.
    - *Interopérabilité (2,75/5)* : API documentée et connecteurs, mais pas de standards ouverts
      intrinsèques.
    - *Coût (3/5)* : Licence commerciale récurrente (@opex). Coût non négligeable comparé au libre.
    - *Pérennité (3,5/5)* : Entreprise en croissance (Scale-up), mais ne dispose pas de la
      communauté massive d'un projet historique.
  ],
  "HarfangLab est le choix 'Performance & Souveraineté'. Techniquement très abouti (Agent Rust, inspection mémoire). Cependant, son caractère propriétaire et son coût le placent en second choix derrière Wazuh pour un projet priorisant le Logiciel Libre.",
)

=== Elastic Security

Elastic Security est le module de sécurité de la suite Elastic (ELK), passant de la gestion de logs
au XDR.

#fact-sheet(
  "Elastic Security",
  "États-Unis 🇺🇸",
  "Source Available (SSPL / ELv2)",
  "Freemium / Licence Enterprise",
  65,
  [
    - *Données (3,33/5)* : Hébergement On-Premise possible. Contrôle total des index.
    - *Gouvernance (1,33/5)* : Société cotée (NYSE). Pressions financières dictant la roadmap.
    - *Licence (2,33/5)* : N'est plus Open Source (OSI). Licence 'Source Available' restrictive sur
      l'usage commercial.
    - *Interopérabilité (5/5)* : Standard de marché (@ecs). Écosystème de connecteurs immense.
    - *Coût (3/5)* : Modèle complexe. Fonctions avancées (@ml) souvent payantes.
    - *Pérennité (4,5/5)* : Référence mondiale incontournable dans la gestion de données.
  ],
  "Un challenger technique puissant pour l'investigation (Threat Hunting). Toutefois, son statut de société cotée et sa licence non-libre constituent des freins pour l'autonomie stratégique absolue.",
)

=== Synthèse et Recommandation EDR

L'analyse comparative inclut également les leaders du marché (Microsoft Defender, CrowdStrike) pour
illustrer l'écart en matière de souveraineté.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Wazuh*], [*HarfangLab*], [*Elastic*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*], score-badge(80), score-badge(57.5), score-badge(65),
    [*Licence*], [GPLv2], [Propriétaire], [SSPL],
    [*Point fort*], [Souveraineté], [Performance], [Investigation],
  ),
  caption: [Comparatif synthétique des scores EDR],
)

*Recommandation :* *Wazuh* est retenu comme la solution cible (Note 80/100). Il offre le meilleur
compromis entre couverture fonctionnelle (@FIM, réponse active), maîtrise des coûts et indépendance
technologique. *HarfangLab* (58/100) reste une alternative crédible pour des besoins de performance
ou s'il y a necessité d'une certification ANSSI.

#radar_solutions(
  titre: "Comparatif des solutions EDR",
  produits: (
    (
      name: "Microsoft Defender",
      value: (0.7, 0, 1, 3, 3, 3.5),
      color: "rgb(217, 70, 239)",
    ),
    (
      name: "Wazuh",
      value: (3.33, 1.66, 5, 4.5, 5, 4.5),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "HarfangLab",
      value: (5, 3, 0, 2.75, 3, 3.5),
      color: "rgb(52, 152, 219)",
    ),
    (
      name: "Elastic Security",
      value: (3.33, 1.33, 2.33, 5, 3, 4.5),
      color: "rgb(241, 196, 15)",
    ),
  ),
)
