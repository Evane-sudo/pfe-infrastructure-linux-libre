#import "../conf.typ": *

== Brique fonctionnelle : Gestion des politiques et configurations du parc

Dans le cadre de la transition des postes de travail vers un écosystème Linux, l'abandon des outils Microsoft (MECM/SCCM, Intune) nécessite l'adoption de solutions "Infrastructure as Code" (IaC).

Cette section évalue trois solutions majeures du marché : *Ansible*, *Puppet* et *Rudder*, à l'aune de l'Indice d'Autonomie Stratégique.

La grille d'évaluation complétée est accessible ici @grille_eval_ias_outil_conf_poste.

=== Ansible

Ansible est une solution libre sans-agent pour l'automatisation de la configuration d'ordinateurs.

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
    [*Score global*], score-badge(71), score-badge(47), score-badge(64),
    [*Juridiction*], [🇺🇸 US], [🇺🇸 US], [🇪🇺 EU],
    [*Approche*], [Push & Pull (SSH)], [Pull (Agent)], [Pull (Agent)],
  ),
  caption: [Comparatif synthétique des scores IASSN],
)

*Recommandation :*
L'analyse croisée des solutions d’orchestration révèle l’absence de leader hégémonique sur l'ensemble des piliers de l'Indice d’Autonomie Stratégique. Le choix final de la brique dépendra donc d’un arbitrage entre maturité technologique et impératifs de souveraineté.
Ansible s’impose comme le choix de la standardisation opérationnelle. Son architecture sans agent et l'omniprésence de ses compétences sur le marché facilitent une intégration rapide et garantissent une excellente interopérabilité. Toutefois, sa gouvernance centralisée aux États-Unis impose une acceptation du risque lié aux législations extraterritoriales.
À l’inverse, Rudder se distingue par son adéquation aux enjeux de Maintien en Condition de Sécurité (MCS). En tant que solution française, elle offre les meilleures garanties en matière de souveraineté juridique. Son interface graphique constitue un levier d'adoption pertinent pour les équipes moins familières avec l'approche "Infrastructure as Code", bien que son modèle de tarification par nœud doive être mis en perspective avec les volumes du parc à gérer.
Enfin, pour les infrastructures privilégiant une autonomie totale vis-à-vis des éditeurs commerciaux, OpenVox représente une alternative résiliente. En tant que fork libre, il permet de pérenniser les environnements basés sur Puppet tout en s'affranchissant des risques de fermeture de l'écosystème.

#radar_solutions(
  titre: "Comparatif des solutions de configuration des postes",
  produits: (
    (name: "Ansible", value: (2.67, 1, 5, 4.5, 4.3, 3.5), color: "#2ecc71"),
    (name: "Puppet", value: (2.67, 0.33, 2.33, 3, 3, 2.5), color: "#ff0000"),
    (name: "Rudder", value: (4.33, 3.67, 2.33, 3, 3, 3), color: "#3498db"),
    (name: "OpenVox", value: (3.67, 4.33, 5, 3, 3.67, 2.5), color: "#d946ef"),
  ),
)
