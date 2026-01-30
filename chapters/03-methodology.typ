// chapters/03-methodologie.typ

#import "../macros.typ": *

= Méthodologie d'évaluation et de notation


Cette section détaille le cadre théorique et les métriques utilisées pour évaluer l'autonomie
stratégique numérique des solutions auditées.
// TODO: Reprendre l'introduction du chapitre pour mieux décrire ce qui est en jeu ici dire que on a
// va présenter le cadre théorique de l'étude (le vocabulaire, les termes etc.), et le cadre
// analytique (création de l'ias)

== Définition des notions clés

La précision terminologique est critique dans un contexte où le terme "souveraineté" est de plus en
plus souvent utilisé comme un argument marketing, du "sovereign washing" @tuta.

=== Souveraineté Numérique et Autonomie Stratégique

Il est impératif de distinguer la posture politique de la capacité opérationnelle, distinction
soulignée par les travaux récents sur la géopolitique du numérique @coelho_livre.

- *@souverainete-numerique :* Capacité de l'État ou de l'organisation à faire respecter ses droits
  et sa législation dans le cyberespace. Elle s'oppose à l'extra-territorialité du droit (ex:
  @cloud-act @cloud_act). C'est une notion juridique.
- *@autonomie-strategique :* Capacité à agir librement, à choisir ses dépendances et à ne pas être
  soumis à la coercition d'un tiers (fournisseur ou état étranger). L'objectif n'est pas l'autarcie,
  mais la maîtrise des dépendances critiques. C'est une notion opérationnelle.

Dans cette perspective, le logiciel libre s'impose comme le seul levier technologique capable de
concrétiser l'autonomie stratégique d'une organisation. Contrairement au modèle propriétaire, qui
maintient l'organisation dans une dépendance contractuelle et technique vis-à-vis de l'éditeur, ou à
certaines formes d'Open Source conservant des verrous commerciaux, le logiciel libre transfère la
maîtrise intégrale de l'outil à l'organisation. En garantissant juridiquement les libertés d'étude,
de modification et de redistribution, il offre une assurance contre l'obsolescence programmée ou
l'abandon d'un produit par son éditeur grâce à la possibilité de créer une dérivation (@fork). Cette
capacité à auditer le code et à en maintenir l'évolution en interne ou via un tiers constitue la
condition _sine qua non_ pour s'affranchir de toute coercition extérieure et choisir ses dépendances
sans les subir.

De plus l'écosystème libre propose désormais des briques technologiques matures, robustes et
éprouvées pour le poste de travail (navigateurs, suites bureautiques, outils de collaboration),
rendant la transition techniquement réaliste.

L'évaluation qui suit vise donc à mesurer l'*Autonomie Stratégique* de l'organisation à travers le
choix de ses outils numériques afin d'assurer une maîtrise des dépendances critiques.

=== Logiciel Libre, Open Source et Propriétaire

Chaque logiciel est soumis à une licence qui définit le pouvoir de l'utilisateur⸱rice sur le
logiciel. Si l'accès au code source est une condition _sine qua non_ de l'auditabilité, c'est bien
la nature juridique de la licence qui accorde (ou non) les "4 libertés" fondamentales.
// TODO: Reformuler ça c'est pas très clair à la relecture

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
    [#text(fill: red)[*Dépendance totale*]. \ Audit de sécurité impossible par un tiers de
      confiance.],

    [*Open Source*],
    [Modèle de développement. Code visible, souvent pragmatique, mais parfois restrictif (Open
      Core).],
    [#text(fill: orange)[*Transparence partielle*]. \ Des briques propriétaires peuvent être
      cachées. Ce mode ne permet pas de garantir la pérennité d'accès et d'utilisation du
      logiciel.],

    [*Logiciel Libre*],
    [Liberté d'utiliser, étudier, modifier et redistribuer.],
    [#text(fill: green)[*Maîtrise totale*]. \ Garantie de pérennité (@fork possible) et
      d'indépendance.],
  ),
  caption: [Comparaison des modèles de distribution logicielle],
)


== Construction de l'Indice d'Autonomie Stratégique (IAS)

Dans un contexte géopolitique instable, la dépendance technologique constitue un risque critique
pour les organisations européennes. Inspiré par les travaux du Cigref @cigref2025, du "Cloud
Sovereignty Framework" @eu_cloud_sov de l'UE, du référentiel SecNumCloud @anssi_secnumcloud de
l'ANSSI, et principalement du travail de l'aDRI qui a créé l'Indice de Résilience Numérique (IRN)
@irn, nous avons construit l'*Indice d'Autonomie Stratégique (IAS)*.

Cet indice permet de fonder le choix d’alternatives sur des faits mesurables, il est structuré
autour de six piliers. Afin d'assurer une analyse granulaire et précise, chaque pilier est subdivisé
en plusieurs critères, permettant d'identifier avec exactitude les forces et les dépendances de
chaque solution auditée. Cependant, une distinction méthodologique fondamentale justifie la création
de l'IAS en complément de l'IRN. Là où l'IRN agit comme un indicateur *macroscopique* destiné aux
Directions Générales pour mesurer la vulnérabilité globale de l'organisation (culture du risque,
processus, part globale des dépenses), l'IAS se positionne comme son pendant *opérationnel et
microscopique*.

L'IAS ne note pas l'entreprise, mais la solution technique elle-même. Il constitue le levier
d'action permettant aux DSI de concrétiser les objectifs de résilience fixés par l'IRN, en
descendant au niveau de granularité nécessaire pour arbitrer factuellement entre deux logiciels
concurrents.

Cet indice permet ainsi de fonder le choix d’alternatives sur des critères mesurables selon six
piliers, dépassant la simple analyse fonctionnelle ou financière.

Nous avons fait le choix méthodologique d'une échelle discrète, interdisant les notes intermédiaires
(comme 2 ou 4) lors de l'évaluation unitaire des critères. Ce parti pris répond à trois objectifs
stratégiques :

- *Forcer la décision* : Cette contrainte oblige l'auditeur à arbitrer.
- *Valoriser les sauts qualitatifs* : L'échelle 0-1-3-5 permet de pondérer plus lourdement les
  progrès qu'une échelle linéaire classique. Le passage du statut "Risque Élevé" (1) au statut
  "Risque Mitigé" (3) représente un saut de maturité majeur qui mérite d'être mathématiquement
  valorisé.
- *Garantir la nuance finale* : Si l'évaluation de chaque pilier est stricte ("en escalier"), la
  note globale de la solution (le total des 6 piliers) offre, elle, une finesse de lecture sur 100.

L’indice final est ramené sur une base 100 afin de permettre une comparaison homogène entre
différentes catégories de produits.

Contrairement à une approche par coefficients fixes, l’IAS utilise une pondération dynamique basée
sur la pertinence : si un critère est jugé "Non Concerné" pour une brique logicielle donnée, il est
exclu du calcul. Cette exclusion recalibre automatiquement le poids relatif des autres piliers,
garantissant que la note finale ne reflète que les enjeux réels de la solution auditée.

#set align(center)
$
  upright("Score IAS") = ((sum upright("Points obtenus")) / (sum upright("Points max des critères applicables"))) times 100
$
#set align(left)

== Les six Piliers de l'Indice d'Autonomie Stratégique

L'évaluation des solutions repose sur une décomposition multidimensionnelle de la "Souveraineté".
Chaque pilier répond à une question vitale pour l'organisation :

1. *AS1 | Maîtrise des données et Juridiction* : Sommes-nous protégés contre l'ingérence d'États
  tiers ? (Analyse de la nationalité, de l'hébergement et du chiffrement).
2. *AS2 | Gouvernance* : Qui décide du futur de nos outils ? (Structure de l'éditeur, transparence
  de la roadmap et contrôle de l'actionnariat).
3. *AS3 | Licence & Ouverture* : Avons-nous le droit de voir, modifier et repartir avec le code ?
  (Nature de la licence et accessibilité réelle du code source).
4. *AS4 | Interopérabilité & Réversibilité* : Pouvons-nous changer de solution sans douleur ? (Usage
  de standards ouverts, qualité des API et facilité d'export des données).
5. *AS5 | Coût & Support* : Maîtrisons-nous la trajectoire financière ? (Modèle de facturation et
  existence d'un écosystème d'experts indépendant de l'éditeur).
6. *AS6 | Pérennité & Sobriété* : La solution est-elle durable et responsable ? (Dynamisme de la
  communauté, diversité des financements et éco-conception).

L'évaluation des solutions du marché pour chaque brique logicielle repose sur l'analyse croisée de
six piliers fondamentaux. La grille d'évaluation est trouvable et téléchargeable ici
@grille_eval_ias.

// NOTE: C'est interminable de lire ça, est-ce qu'il faut pas le basculer en annexe ?
#pillar_box(
  "AS1 : Maîtrise des données et juridiction",
  "Objectif : Évaluer l'exposition aux lois extra-européennes et le contrôle technique sur les données.",
  {
    criteria_table(
      "AS1-1",
      "Nationalité de l'éditeur",
      "Analyse de l'influence de juridictions tierces (ex: Cloud Act, FISA).",
      "Soumis au FISA / Cloud Act. Siège hors UE.",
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
      "Open Core : cœur ouvert, fonctions supplémentaires sous licence propriétaire.",
      "Open Source",
      "Logiciel Libre",
    )
    criteria_table(
      "AS3-2",
      "Accessibilité du code source",
      "Disponibilité du code source pour audit de sécurité ou correction de bugs.",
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
      "Droit de fork autorisé mais restreint par la marque ou brevets.",
      "Droit de fork total : autonomie garantie si l'éditeur disparaît.",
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
      "Code optimisé.",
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

== Interprétation et Limites : Distinguer Souveraineté et Performance

Il est fondamental de dissocier la note IAS de la qualité intrinsèque d'une solution. L'IAS mesure
la résilience et l'indépendance, et non la performance fonctionnelle ou l'expérience
utilisateur⸱rice.

Une note faible ne signifie pas que le produit est "mauvais" ou inefficace. Elle signale une dette
de souveraineté.

Cette distinction est cruciale pour la lecture des résultats :

- *Le cas du "Standard du marché"* : Une solution propriétaire leader (type Microsoft 365 ou
  CrowdStrike) peut offrir des fonctionnalités de pointe et une ergonomie excellente, tout en
  obtenant un score IAS quasi nul. Cela indique que l'usage de cet outil, bien que confortable,
  place l'organisation dans une situation de dépendance forte et subie.

- *Le choix éclairé* : L'objectif de l'IAS n'est pas d'interdire dogmatiquement les solutions ayant
  un score faible, mais de transformer une dépendance invisible en un risque géré. Si une solution à
  faible score est retenue pour des raisons opérationnelles impératives (absence d'alternative
  crédible), ce choix devient une "prise de risque acceptée" qui devra être documentée et
  potentiellement compensée par d'autres mesures de sécurité.

Ainsi, l'IAS ne juge pas la pertinence métier de l'outil, mais calcule le coût politique et
stratégique de son adoption pour une organisation.
