#let glossary-entries = (
  (
    key: "fork",
    short: "fork",
    description: "Action de dérivation d'un dépôt de code source pour pouvoir y apporter des modifications indépendantes sans affecter le projet original.",
  ),
  (
    key: "IAS",
    long: "Indice d'Autonomie Stratégique",
    short: "IAS",
    description: "Méthodologie d'évaluation quantitative élaborée dans le cadre de cette étude pour mesurer le niveau de souveraineté d'une solution numérique. Noté sur 100, cet indice évalue la solution selon six piliers fondamentaux : la maîtrise des données & la juridiction, la gouvernance de l'éditeur, l'ouverture de la licence, l'interopérabilité technique, la maîtrise des coûts & la pérennité. Il sert d'outil d'aide à la décision pour sélectionner les alternatives logicielles minimisant les risques de dépendance technologique.",
  ),
  (
    key: "souverainete-numerique",
    short: "Souveraineté Numérique",
    description: [Capacité de l'État ou de l'organisation à faire respecter ses droits et sa
      législation dans le cyberespace. Elle s'oppose à l'extra-territorialité du droit (ex:
      @cloud-act). C'est une notion juridique distincte de l'autonomie stratégique. Cette
      distinction est critique pour éviter le « sovereign washing », une pratique consistant à
      utiliser le terme souveraineté comme un simple argument marketing pour masquer des dépendances
      technologiques réelles @tuta.
    ],
  ),
  (
    key: "autonomie-strategique",
    short: "Autonomie Stratégique",
    description: "Capacité opérationnelle à agir librement, à choisir ses dépendances et à ne pas être soumis à la coercition d'un tiers (fournisseur ou état étranger). L'objectif n'est pas l'autarcie, mais la maîtrise des dépendances critiques.",
  ),
  (
    key: "cloud-act",
    long: "Clarifying Lawful Overseas Use of Data Act",
    short: "Cloud Act",
    description: [Loi fédérale américaine permettant aux autorités des États-Unis d'accéder aux
      données hébergées par leurs entreprises, quelle que soit la localisation géographique des
      serveurs (y compris en Europe), créant un risque d'ingérence étrangère @cloud_act.],
  ),
  (
    key: "logiciel-libre",
    long: "Logiciel Libre",
    short: "Logiciel Libre",
    description: "Logiciel dont la licence garantit juridiquement les libertés d'utiliser, étudier, modifier et redistribuer le code. Contrairement à l'Open Source qui est un modèle de développement, le Logiciel Libre est une approche garantissant le transfert de maîtrise intégrale de l'outil à l'organisation.",
  ),
  (
    key: "open-core",
    long: "Open Core",
    short: "Open Core",
    description: "Modèle de distribution où le cœur du logiciel est ouvert, mais où les fonctions supplémentaires (souvent indispensables poour les entreprises) sont sous licence propriétaire, maintenant ainsi des verrous commerciaux.",
  ),
  (
    key: "on-premise",
    long: "On-Premise",
    short: "On-Premise",
    description: "Mode d'hébergement où les logiciels et les données sont installés sur les infrastructures locales propres de l'organisation, garantissant un contrôle total des données et des clés de chiffrement, par opposition au SaaS ou au Cloud public.",
  ),
  (
    key: "TCO",
    long: "Total Cost of Ownership",
    short: "TCO",
    description: "Coût Total de Possession. Indicateur financier intégrant non seulement le coût d'acquisition des licences, mais aussi les coûts de maintenance, de formation, de support et de matériel sur l'ensemble du cycle de vie.",
  ),
  (
    key: "IAM",
    long: "Identity & Access Management",
    short: "IAM",
    description: "Gestion des identités et des accès. Brique fonctionnelle centrale permettant d'authentifier les utilisateurs et de gouverner leurs droits d'accès aux ressources du système d'information.",
  ),
  (
    key: "EDR",
    long: "Endpoint Detection and Response",
    short: "EDR",
    description: "Solution de sécurité installée sur les terminaux (postes de travail) assurant la surveillance comportementale pour détecter et bloquer les processus malveillants en temps réel.",
  ),
  (
    key: "MPIP",
    long: "Microsoft Purview Information Protection",
    short: "MPIP",
    description: "Technologie propriétaire de classification et de chiffrement des documents liée à Azure Active Directory, créant une adhérence forte qui rend les fichiers illisibles en dehors de l'écosystème Microsoft sans opération de déchiffrement préalable.",
  ),
  (
    key: "saas",
    long: "Software as a Service",
    short: "SaaS",
    description: [
      Modèle de distribution où le logiciel est hébergé et opéré par le fournisseur sur ses propres
      infrastructures. Dans le cadre de cet audit, ce modèle est souvent qualifié de « captif » et
      identifié comme un risque pour l'@autonomie-strategique en raison de l'exposition juridique
      (@cloud-act) et de l'impossibilité pour l'organisation de maîtriser totalement ses données,
      par opposition au modèle @on-premise.
    ],
  ),
  (
    key: "scibian",
    long: "Scibian",
    description: [
      Distribution GNU/Linux basée sur Debian, utilisée notamment au sein d'EDF pour les besoins de
      R&D et d'ingénierie industrielle @scibian_debconf @scibian_org.
    ],
  ),
  (
    key: "FIM",
    long: "File Integrity Monitoring",
    description: [
      Technologie de surveillance de l'intégrité des fichiers permettant de détecter en temps réel
      toute modification, création ou suppression non autorisée de fichiers critiques du système.
      Cette fonctionnalité est une composante essentielle des solutions de sécurité de type @EDR,
      pour assurer la conformité et détecter les tentatives d'intrusion ou de corruption du système.
    ],
  ),
  (
    key: "ecs",
    long: "Elastic Common Schema",
    description: [
      Spécification de format de données open source définissant un ensemble commun de champs à
      utiliser lors du stockage de données de journaux (logs) et de métriques dans Elasticsearch. Ce
      standard facilite l'interopérabilité et l'analyse croisée des données provenant de sources
      hétérogènes au sein d'un écosystème de sécurité.
    ],
  ),
  (
    key: "ml",
    long: "Machine Learning (Apprentissage Automatique)",
    description: [
      Champ d'étude de l'intelligence artificielle qui s'appuie sur des approches mathématiques et
      statistiques pour permettre aux ordinateurs d'apprendre à partir de données. Dans le contexte
      des solutions de sécurité comme Elastic Security, ces fonctions avancées sont utilisées pour
      la détection d'anomalies comportementales, mais font souvent l'objet d'une tarification
      spécifique.
    ],
  ),
  (
    key: "opex",
    long: "Operating Expense (Dépenses d'exploitation)",
    description: [
      Charges courantes nécessaires au fonctionnement quotidien d'une organisation. Dans le modèle
      informatique propriétaire, l'OpEx inclut les abonnements @saas et les rentes de licences
      logicielles, souvent caractérisés par une absence de levier de négociation et une captivité
      vis-à-vis de l'éditeur.
    ],
  ),
  (
    key: "capex",
    long: "Capital Expenditure (Dépenses d'investissement)",
    description: [
      Investissements destinés à créer une valeur durable ou à acquérir des actifs à long terme. La
      migration vers le logiciel libre permet de transformer une part de l'OpEx en CapEx en
      investissant dans le capital humain, l'expertise interne et la pérennité du système
      d'information.
    ],
  ),
)
