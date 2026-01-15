#import "../conf.typ": *

= Analyse comparative des alternatives

== Solution de gestion des configurations et des politiques du parc

Dans le cadre de la transition des postes de travail vers un écosystème Linux, l'abandon des outils Microsoft (MECM/SCCM, Intune) nécessite l'adoption de solutions "Infrastructure as Code" (IaC).

Cette section évalue trois solutions majeures du marché : *Ansible*, *Puppet* et *Rudder*, à l'aune de l'Indice d'Autonomie Stratégique.

La grille d'évaluation complète est accessible ici @grille_eval_ias_outil_conf_poste.

=== Ansible

Ansible est la solution la plus répandue pour l'automatisation. Elle fonctionne sans agent (via SSH).

#fact-sheet(
  "Ansible (Red Hat / IBM)",
  "États-Unis 🇺🇸",
  "GPLv3 (ansible-core) / Propriétaire (Ansible Automation Platform)",
  "Support Enterprise disponible",
  71,
  [
    - *Données (2.67/5)* : Auto-hébergeable. La sécurisation des données dépend de l'implémentation et des politiques de l'entreprise.
    - *Gouvernance (1/5)* : Projet piloté par Red Hat (IBM). Décisions stratégiques centralisées. Risque lié à un éditeur américain coté en bourse.
    - *Licence (5/5)* : ansible-core est entièrement libre (GPLv3).
    - *Interopérabilité (4.5/5)* : Basé sur YAML et Python. Standard ouvert, formats stables, absence de verrouillage technique.
    - *Coût (4.33/5)* : ansible-core + AWX gratuits. Le support Red Hat pour AAP est onéreux (subscription par nœud).
    - *Pérennité & Sobriété (3.5/5)* : Immense communauté, quasi-standard du marché.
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
  47,
  [
    - *Maîtrise des données & Juridiction (2.67/5) :* Entièrement auto-hébergeable.
    - *Gouvernance (0.34/5) :* Perforce (fonds privé US). Roadmap peu transparente depuis le rachat. Orientation produit dictée par le private equity.
    - *Licence (2.33/5) :* Open Core :
      - *Puppet Open Source* = Apache 2.0, totalement libre.
      - *Puppet Enterprise* = fonctionnalités propriétaires (RBAC avancé, orchestrations, console graphique, Compliance, Node Graph, API étendues).
    - *Interopérabilité (3/5) :* Langage spécifique (Puppet Language). Standard ouvert, mais compétences rares et migrations complexes (lock-in de compétence).
    - *Coût (3/5) :* Offre Enterprise coûteuse, modèle par nœud parfois difficile à anticiper. Version open source gratuite mais sans support officiel.
    - *Pérennité (2.5/5) :* Base installée large, projet mature. Cependant ralentissement de l’innovation et perte de parts de marché face à Ansible.
  ],
  "Puppet reste une solution de configuration déclarative très robuste, adaptée aux environnements critiques. Cependant, le score de l'indice est affaibli par une gouvernance private equity opaque, une dépendance technologique forte à son langage de programmation, et un modèle Open Core qui limite certaines fonctionnalités aux offres propriétaires.",
)


=== Rudder

Rudder est une solution française de "Continuous Configuration", conçue spécifiquement pour l'audit et la conformité. Contrairement à Puppet et Ansible, Rudder adopte une approche différente. Plutôt que d’apprendre un langage, il propose une interface web graphique où les serveurs peuvent être configurés à la souris. En sélectionnant le résultat attendu (installer un package, configurer un service…), en ajoutant les paramètres, Rudder s’occupe du reste.

#fact-sheet(
  "Rudder (Normation)",
  "France / Union Européenne 🇫🇷 🇪🇺",
  "Apache 2.0 / Propriétaire (plugins)",
  "Souscription par noeud avec support & plugins supplémentaires.",
  64,
  [
    - *Données (4.34/5)* : Éditeur français, déploiement On-Premise. Données sous juridiction française/UE. Aucun hébergement ni télémétrie imposée. Conformité RGPD et non-soumission au Cloud Act.
    - *Gouvernance (3.67/5)* : PME française indépendante. Gouvernance orientée communauté. Roadmap et échanges actifs. Reste toutefois moins structurée qu’un consortium/fondation.
    - *Licence (2.34/5)* : Solution coeur libre avec des plugins propriétaires. Le modèle économique repose sur le support, l’expertise et les services.
    - *Interopérabilité (3/5)* : API REST complète. Agents multiplateformes (Linux/Unix/Windows). Format déclaratif ouvert (YAML).
    - *Coût (3/5)* : Coût par noeud à l'année avec accès à un support dédié.
    - *Pérennité (3/5)* : Projet actif depuis plus de 10 ans, maintenu de façon continue par l'entreprise Normation. Communauté plus restreinte qu’Ansible et Puppet.
  ],
  "Rudder est un candidat intéressant, notamment pour des équipes ops traditionnelles qui préfèrent une interface graphique au code. Pour une organisation qui doit qui prouver sa conformité lors d’audits (ISO 27001, PCI-DSS…).",
)

=== Synthèse et Recommandation

L'analyse des différentes solutions de configuration du poste de travail met en évidence des solutions correspondant à des besoins différents.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Ansible*], [*Puppet*], [*Rudder*]),
    table.hline(stroke: 0.5pt + black),
    [*Score global*], score-badge(4.3), score-badge(3), score-badge(3.6),
    [*Juridiction*], [🇺🇸 US], [🇺🇸 US], [🇪🇺 EU],
    [*Approche*], [Push & Pull (SSH)], [Pull (Agent)], [Pull (Agent)],
  ),
  caption: [Comparatif synthétique des scores IASSN],
)

*Recommandation :* Pour un Opérateur d'Importance Vitale, l'usage d'*Ansible* reste pertinent pour l'orchestration et la configuration d'un parc informatique grâce à sa standardisation. Cependant, en terme de *Maintien en Condition de Sécurité (MCS)*, *Rudder* semble également pertinent, son interface graphique pourrait être particulièrement adaptée pour des équipes ops peu enclines à de l'infrastructure as code (IaC). C'est une piste à étudier, en faisant attention à la tarification par noeud qui pourrait freiner ce choix.

#radar_solutions(
  titre: "Comparatif des solutions de configuration des postes",
  produits: (
    (name: "Ansible", value: (2.67, 1, 5, 4.5, 4.3, 3.5), color: "#2ecc71"),
    (name: "Puppet", value: (2.67, 0.33, 2.33, 3, 3, 2.5), color: "#ff0000"),
    (name: "Rudder", value: (4.33, 3.67, 2.33, 3, 3, 3), color: "#3498db"),
    (name: "OpenVox", value: (3.67, 4.33, 5, 3, 3.67, 2.5), color: "#d946ef"),
  ),
)

== Brique fonctionnelle : Sécurité des Endpoints (EDR/XDR)

Cette section analyse les solutions de détection et de réponse aux incidents (EDR/XDR). L'objectif est de remplacer des solutions propriétaires comme Microsoft Defender ou CrowdStrike par une solution assurant une télémétrie transparente et une maîtrise totale des données.

L'analyse se base sur la capacité des outils à répondre aux fonctions principales (FIM, détection comportementale, réponse active) tout en respectant les contraintes de ressources et de compatibilité Linux.

=== Wazuh

Wazuh est une plateforme de sécurité unifiée (XDR/SIEM) née d'un fork d'OSSEC. C'est le standard de facto de l'Open Source.

#fact-sheet(
  "Wazuh",
  "International / USA (Siège) 🇺🇸",
  "GPLv2 (100% Libre)",
  "Communautaire. Support pro disponible.",
  4.7,
  [
    - *Données (5/5)* : Architecture On-Premise totale. L'organisation possède toute la chaîne, de l'agent au stockage. Aucune télémétrie sortante.
    - *Gouvernance (3/5)* : Piloté par Wazuh Inc (USA). Bien que le code soit ouvert, la gouvernance reste privée.
    - *Licence (5/5)* : GPLv2. Logiciel libre strict. Toutes les fonctionnalités (même Enterprise) sont incluses.
    - *Interopérabilité (5/5)* : Utilise JSON et une API REST complète. Intégration aisée avec TheHive, Cortex, Grafana.
    - *Coût (5/5)* : Licence 0€. Modèle économique basé sur le service. TCO maîtrisé.
    - *Pérennité (5/5)* : Communauté massive, releases fréquentes. Risque technologique nul.
  ],
  "Wazuh représente le choix rationnel pour concilier sécurité avancée et souveraineté. Sa note de 28/30 reflète une adéquation quasi-parfaite, ne concédant des points que sur la nationalité US de l'entité support, risque mitigé par la licence GPLv2 qui sanctuarise le code.",
)

=== HarfangLab

HarfangLab est un EDR français certifié par l'ANSSI, conçu pour l'excellence technique et la faible empreinte ressource.

#fact-sheet(
  "HarfangLab",
  "France 🇫🇷",
  "Propriétaire",
  "Commercial (Abonnement)",
  3.0,
  [
    - *Données (5/5)* : Société de droit français. Hébergement On-Premise ou Cloud SecNumCloud. Immunité au Cloud Act.
    - *Gouvernance (3/5)* : PME européenne indépendante. Roadmap claire mais gouvernance privée.
    - *Licence (1/5)* : Code fermé. L'audit complet est impossible sans accord spécifique. Pas de libertés logicielles.
    - *Interopérabilité (3/5)* : API documentée et connecteurs, mais pas de standards ouverts intrinsèques.
    - *Coût (3/5)* : Licence commerciale récurrente (OPEX). Coût non négligeable comparé au libre.
    - *Pérennité (3/5)* : Entreprise en croissance (Scale-up), mais ne dispose pas de la communauté massive d'un projet historique.
  ],
  "HarfangLab est le choix 'Performance & Souveraineté'. Techniquement très abouti (Agent Rust, inspection mémoire), il est idéal pour les OIV. Cependant, son caractère propriétaire et son coût le placent en second choix derrière Wazuh pour un projet priorisant le Logiciel Libre.",
)

=== Elastic Security

Elastic Security est le module de sécurité de la suite Elastic (ELK), passant de la gestion de logs au XDR.

#fact-sheet(
  "Elastic Security",
  "États-Unis 🇺🇸",
  "Source Available (SSPL / ELv2)",
  "Freemium / Licence Enterprise",
  3.7,
  [
    - *Données (5/5)* : Hébergement On-Premise possible. Contrôle total des index.
    - *Gouvernance (1/5)* : Société cotée (NYSE). Pressions financières dictant la roadmap.
    - *Licence (3/5)* : N'est plus Open Source (OSI). Licence 'Source Available' restrictive sur l'usage commercial.
    - *Interopérabilité (5/5)* : Standard de marché (ECS). Écosystème de connecteurs immense.
    - *Coût (3/5)* : Modèle complexe. Fonctions avancées (ML) souvent payantes.
    - *Pérennité (5/5)* : Référence mondiale incontournable de la Data.
  ],
  "Un challenger technique puissant pour l'investigation (Threat Hunting). Toutefois, son statut de société cotée et sa licence non-libre constituent des freins pour l'autonomie stratégique absolue.",
)

=== Synthèse et Recommandation EDR

L'analyse comparative inclut également les leaders du marché (Microsoft Defender, CrowdStrike) pour illustrer l'écart en matière de souveraineté.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Wazuh*], [*HarfangLab*], [*Elastic*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*], score-badge(4.7), score-badge(3.0), score-badge(3.7),
    [*Licence*], [GPLv2], [Propriétaire], [SSPL],
    [*Point fort*], [Souveraineté], [Performance], [Investigation],
  ),
  caption: [Comparatif synthétique des scores EDR],
)

*Recommandation :* *Wazuh* est retenu comme la solution cible (Note 28/30). Il offre le meilleur compromis entre couverture fonctionnelle (FIM, Réponse active), maîtrise des coûts et indépendance technologique. *HarfangLab* (18/30) reste une alternative crédible si des besoins de performance extrêmes ou une certification ANSSI deviennent bloquants.

#radar_solutions(
  titre: "Comparatif des solutions EDR",
  produits: (
    (
      name: "Wazuh",
      value: (5, 3, 5, 5, 5, 5),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "HarfangLab",
      value: (5, 3, 1, 3, 3, 3),
      color: "rgb(52, 152, 219)",
    ),
    (
      name: "Elastic Security",
      value: (5, 1, 3, 5, 3, 5),
      color: "rgb(241, 196, 15)",
    ),
    (
      name: "Microsoft Defender",
      value: (1, 1, 1, 3, 1, 5),
      color: "rgb(217, 70, 239)",
    ),
  ),
)
