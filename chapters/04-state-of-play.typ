#import "../macros.typ": *

// TODO: Reprendre cette partie pour faire quelque chose de plus rédigé, appliquer l'IAS aux
// différentes briques. Montrer que toutes les briques dépendent de M$ et que ça peut poser pb.

= État des lieux de l'architecture Poste de Travail

Ce chapitre vise à dresser un bilan technique et fonctionnel de l’architecture de gestion classique
autour d'un poste de travail Windows. Il cherche à identifier les dépendances critiques et les
mécanismes structurants, constituant le référentiel indispensable permettant de comprendre le mode
de gestion du parc informatique afin de pouvoir identifier les dépendances et explorer des
alternatives souveraines.

== Cartographie des briques actuelles

L’infrastructure généralement mise en place s'inscrit de plus en plus dans une logique d'hybridation
imposée par Microsoft. Entre les composants historiques *On-Premise* (Active Directory, SCCM, DFS)
et les services *Cloud* de l'écosystème (Entra ID, Intune, Microsoft 365).

Cette configuration matérialise la stratégie de transition vers le modèle *Cloud First* imposée par
l'éditeur.

Le schéma ci-dessous modélise l'architecture en distinguant deux sphères logiques :
- *La zone d’administration* : matérialisant l'environnement géré par les administrateur⸱ice⸱s
  (identité, mécanismes de gouvernance, ...).
- *La zone poste de travail* : matérialisant l'environnement numérique manipulé par les
  utilisateur⸱rice⸱s (applications, suite bureautique, collaboration, ...).

#figure(
  image("../assets/schema-gestion-parc-windows.png", width: auto),
  caption: [Schéma d’architecture global du poste de travail Windows],
) <schema_gestion_parc_windows>

== Découpage en briques fonctionnelles

Nous pouvons identifier sept blocs logiques permettant de représenter les briques fonctionnelles
essentielles s'architecturant autour d'un poste de travail.

=== Identité et Conformité

Ce bloc a pour rôle de :

- *Authentifier* les utilisateur⸱rice⸱s et les machines.
- *Autoriser* l'accès aux ressources
- *Gouverner la donnée* en appliquant des étiquettes de sensibilité qui suivent l'information
  partout où elle transite.

#fact-sheet(
  "Microsoft Entra ID",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  39,
  [
    - *Données (0,7/5)* : Soumis au droit américain (CLOUD Act, FISA). Hébergement sur Azure (non
      souverain). Les clés de l'identité sont gérées par l'éditeur.
    - *Gouvernance (1/5)* : Géant technologique US. Roadmap décidée unilatéralement, évolutions
      parfois forcées.
    - *Licence (0/5)* : Code fermé. Aucun audit indépendant possible.
    - *Interopérabilité (3,5/5)* : Excellent support des standards (SAML, OIDC) et API Graph
      puissante, mais réversibilité très complexe (Lock-in fort).
    - *Coût (3/5)* : Modèle SaaS captif. Les fonctions de sécurité avancées nécessitent des licences
      coûteuses.
    - *Pérennité (3,5/5)* : Leader mondial financièrement intouchable, mais empreinte écologique
      élevée (service "always-on" mondial).
  ],
  "Entra ID est est l'outil d'authentification et d'autorisation de Microsoft. Son score IAS est critique, en effet confier les clés chiffrement des identités numérique à un acteur soumis à une juridiction extra-européenne expose tout le système d'information.",
)

=== Gestion de Parc (Maintien en Condition Opérationnelle)

Ce bloc assure le cycle de vie technique du poste de travail. Il remplit trois fonctions clés :
- L'*enrôlement* initial du matériel dans le système d'information.
- La *configuration* des paramètres du système d'exploitation (stratégies de sécurité, réglages).
- La *distribution* des mises à jour logicielles et des correctifs de sécurité (Patch Management).

#fact-sheet(
  "Windows 11",
  "USA 🇺🇸",
  "Propriétaire",
  "Coût par machine (Abonnement)",
  8,
  [
    - *Données (0,34/5)* : Collecte native et continue de données télémétriques et diagnostiques
      vers les serveurs de l'éditeur. Soumission au cadre légal américain (FISA, Cloud Act)
      permettant l'accès aux données par les autorités fédérales.
    - *Gouvernance (0,34/5)* : Contrôle unilatéral des évolutions par une société cotée. Les mises à
      jour de fonctionnalités et l'intégration de services tiers (publicité, IA) sont souvent
      imposées sans consentement explicite de l'utilisateur.
    - *Licence (0/5)* : Système "Boîte noire" au code source fermé. Interdiction totale d'audit
      indépendant approfondi, de modification du noyau ou de redistribution d'une version allégée.
    - *Interopérabilité (2,5/5)* : Écosystème applicatif immense (Win32/.NET) mais non portable,
      créant une forte captivité (Vendor Lock-in). L'adhérence au matériel via TPM 2.0 renforce le
      verrouillage technologique.
    - *Coût (3,67/5)* : Coûts d'acquisition souvent masqués (OEM) ou prévisibles (Volume Licensing).
      L'écosystème de support est omniprésent, facilitant la maintenance malgré la complexité du
      système.
    - *Pérennité (1,5/5)* : Obsolescence matérielle programmée via des prérequis stricts (CPU
      récents, TPM 2.0) excluant un parc informatique fonctionnel. Consommation élevée de ressources
      système par rapport aux alternatives légères.
  ],
  "Windows est le système d'exploitation bureautique leader sur le marché. Cependant, son adoption impose une télémétrique active, et une dépendance envers les décisions stratégiques de Microsoft, comme pour l'obsolescence de millions de terminaux lors de la bascule vers Windows 11.",
)

#fact-sheet(
  "Microsoft Intune",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  38,
  [
    - *Données (0,7/5)* : Soumis au droit américain (CLOUD Act). Hébergement sur Azure (non
      souverain). Télémétrie des terminaux et clés de chiffrement gérées par l'éditeur.
    - *Gouvernance (1/5)* : Stratégie décidée aux USA. Dépendance totale aux cycles de vie
      Microsoft.
    - *Licence (0/5)* : Code fermé, impossible à auditer indépendamment.
    - *Interopérabilité (3/5)* : Pilotage par API Graph excellent. Mais réversibilité critique :
      changer de MDM implique souvent la réinitialisation complexe des appareils (Vendor Lock-in
      extrême).
    - *Coût (3/5)* : Modèle de rente, les licences sont souvent incluses dans les bundles (E3/E5)
      liés aux postes.
    - *Pérennité (3,5/5)* : Solidité financière maximale. Empreinte carbone élevée due à la
      communication constante appareils-cloud.
  ],
  "Intune est la solution centralisée de gestion d'un parc informatique Windows.",
)

*Analyse :*
#text(style: "italic")[
  La gestion via Intune implique une télémétrie forcée. Le contrôle sur les mises à jour limité,
  réduisant l'autonomie opérationnelle.
]

=== Socle Réseau

Il s'agit des services de bas niveau indispensables à la communication.
- Les services de *résolution et d'adressage* (DNS/DHCP) permettent au poste de se connecter au
  réseau.
- La *gestion du temps* (NTP) est critique pour la validité des tickets d'authentification et des
  journaux.
- La *cryptographie* (PKI) fournit les certificats nécessaires au chiffrement des flux et à
  l'authentification forte.

=== Stockage

Ce bloc gère la conservation du patrimoine informationnel. L'architecture actuelle tend à scinder ce
rôle en deux :
- Le *stockage personnel synchronisé*, permettant la mobilité de l'utilisateur⸱rice (accès aux
  fichiers depuis n'importe quel terminal).
- Le *stockage partagé*, structurant les dossiers d'équipe et les archives froides de
  l'organisation.

#fact-sheet(
  "Microsoft OneDrive",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement + Stockage)",
  42,
  [
    - *Données (0,7/5)* : Soumis au droit américain (CLOUD Act). Hébergement sur l'infrastructure
      Azure/SharePoint. Chiffrement géré par Microsoft (accès technique possible).
    - *Gouvernance (1/5)* : Stratégie produit décidée unilatéralement aux USA. Intégration forcée
      avec Teams/SharePoint.
    - *Licence (0/5)* : Code fermé. Aucune transparence sur le moteur de synchronisation ou de
      déduplication.
    - *Interopérabilité (4/5)* : Point fort relatif. Les fichiers stockés sont des standards ISO
      (Office Open XML, PDF). L'API Graph est excellente. La récupération des fichiers est simple,
      mais la réversibilité des métadonnées (partages, historique) est complexe.
    - *Coût (3/5)* : Inclus dans les licences M365 de base, mais coût additionnel pour le stockage
      excédentaire. Modèle captif par le volume.
    - *Pérennité (3,5/5)* : Pérennité financière absolue. Impact environnemental fort (réplication
      des données et versioning gourmand).
  ],
  "OneDrive est la solution de stockage et partage des données de Microsoft.",
)

*Analyse :*
#text(style: "italic")[
  Le stockage des données sur des clouds publics (Microsoft) pose des problèmes majeurs de
  juridiction et de confidentialité (chiffrement géré par l'hébergeur).
]

=== Applications (Outillage Métier)

Ce bloc représente la couche de productivité. Son rôle est de mettre à disposition les exécutables
nécessaires au travail quotidien.

#fact-sheet(
  "Suite bureautique Microsoft",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  9,
  [
    - *Données (0,67/5)* : Assujettissement de l'éditeur au Cloud Act et FISA. Même en usage local,
      la télémétrie et l'incitation forte au stockage Cloud (OneDrive) exposent les données aux
      juridictions américaines.
    - *Gouvernance (0,34/5)* : Pilotage commercial unilatéral sans droit de regard des utilisateurs.
      Les choix d'interface et de fonctionnalités sont imposés, parfois au détriment des habitudes
      de travail établies.
    - *Licence (0/5)* : Code source fermé et propriétaire. Interdiction stricte de rétro-ingénierie
      ou de modification, créant une opacité totale sur les mécanismes internes du logiciel.
    - *Interopérabilité (2,5/5)* : Formats de fichiers (OOXML) techniquement ouverts mais dont la
      complexité et les spécificités d'implémentation compliquent la compatibilité parfaite avec les
      suites alternatives. Forte adhérence technique liée aux macros (VBA).
    - *Coût (3,67/5)* : Bascule progressive vers un modèle locatif (abonnement) augmentant le coût
      sur le long terme. Le marché du support est néanmoins très concurrentiel et mature.
    - *Pérennité (2/5)* : Pérennité économique assurée, mais pérennité matérielle faible.
      L'inflation des besoins en ressources (RAM/Disque) et l'intégration de fonctionnalités IA
      alourdissent l'empreinte environnementale.
  ],
  "La suite bureautique de Microsoft propose une gamme de produits complète pour l'édition de documents, cependant son adoption entérine une dépendance forte aux formats propriétaires (macro VBA).",
)

=== Sécurité
Ce bloc agit directement sur le poste. Il assure :

- L'*intégrité du système* via le chiffrement du disque (protection contre le vol physique).
- La *surveillance comportementale* (@EDR) pour détecter et bloquer les processus malveillants en
  temps réel.
- Le *filtrage des flux* entrants et sortants (Firewall local).

#fact-sheet(
  "Microsoft Defender",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  40,
  [
    - *Données (0,7/5)* : Soumis au droit américain (CLOUD Act, FISA). Hébergement sur Azure. La
      télémétrie de sécurité (fichiers suspects, métadonnées) est analysée dans le cloud Microsoft.
    - *Gouvernance (1/5)* : Stratégie globale décidée aux USA. Roadmap unilatérale.
    - *Licence (0/5)* : Code fermé. Impossible de vérifier comment le moteur traite les données
      sensibles.
    - *Interopérabilité (3/5)* : API Graph très complète pour l'orchestration. Cependant, les
      politiques de détection et les règles d'exclusion sont propriétaires : la migration vers un
      autre EDR nécessite de tout reconstruire.
    - *Coût (3/5)* : Souvent perçu comme "gratuit" car inclus dans les licences E5, mais le coût
      facial est élevé. Modèle captif.
    - *Pérennité (3,5/5)* : Pérennité financière assurée. Impact écologique notable dû à l'analyse
      cloud intensive (IA/ML).
  ],
  "Microsoft Defender est l'outil de sécurisation des postes proposé par Microsoft. Son score IAS est faible : l'analyse des menaces en temps réel implique l'envoi de métadonnées critiques vers une infrastructure sous juridiction américaine.",
)

=== Collaboration

Ce bloc fonctionnel est devenu le point d'entrée principal de l'environnement de travail numérique.
Il agrège :
- *Les échanges synchrones* : Messagerie instantanée, visioconférence et téléphonie.
- *Les échanges asynchrones* : Messagerie électronique classique (Mail) et gestion de temps
  (Agenda/Calendrier).
- *La co-édition* : Capacité à travailler à plusieurs en temps réel sur le même document.

#fact-sheet(
  "Teams",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  30,
  [
    - *Données (0,67/5)* : Soumission aux lois extra-territoriales américaines (FISA, Cloud Act). Le
      chiffrement est géré par la plateforme, exposant les métadonnées et contenus aux requêtes
      administratives tierces.
    - *Gouvernance (0,33/5)* : Stratégie produit décidée unilatéralement par une entité commerciale
      cotée. Aucune influence des utilisateur⸱rice⸱s sur la roadmap ou la pérennité des
      fonctionnalités.
    - *Licence (0/5)* : Architecture fermée et code source inaccessible. Impossibilité d'auditer le
      fonctionnement interne ou de dupliquer l'infrastructure indépendamment de l'éditeur.
    - *Interopérabilité (3/5)* : API (Microsoft Graph) étendue permettant de nombreuses
      intégrations, contrebalancée par une forte complexité d'extraction des données (conversations,
      wikis) hors de l'écosystème.
    - *Coût (3/5)* : Modèle de rente, coût par licence.
    - *Pérennité (2/5)* : Pérennité de l'éditeur assurée. Le client lourd (basé sur
      Electron/WebView) est gourmand en ressources (RAM/CPU), accélérant l'obsolescence du parc
      matériel.
  ],
  "Teams est une plateforme de messagerie instantanée et de collaboration, cependant son adoption implique une dépendance technologique forte et une exposition à l'extraterritorialité du droit américain.",
)

*Teams :* #score-badge(30)

#fact-sheet(
  "Exchange Online",
  "USA 🇺🇸",
  "Propriétaire",
  "SaaS (Abonnement)",
  41,
  [
    - *Données (0,67/5)* : Soumission directe au droit extra-territorial américain (FISA 702, Cloud
      Act). Le chiffrement est géré par l'éditeur, permettant techniquement l'accès ou l'indexation
      des contenus hébergés.
    - *Gouvernance (0,3/5)* : Pilotage centralisé par une société cotée. Les choix d'évolution
      (roadmap) sont unilatéraux, incluant l'arrêt de protocoles historiques sans validation
      communautaire.
    - *Licence (0/5)* Code source inaccessible. Pas de possibilité d'audit de sécurité indépendant,
      de modification ou de redistribution autonome.
    - *Interopérabilité (4/5)* : Support étendu des standards de messagerie (SMTP, IMAP) et API
      complète (Microsoft Graph). L'export complet des données reste néanmoins complexe (formats
      propriétaires PST).
    - *Coût (3,67/5)* : Modèle de rente (SaaS) sujet aux évolutions tarifaires. L'écosystème de
      maintenance est cependant vaste et ouvert, permettant une mise en concurrence des prestataires
      de support.
    - *Pérennité (3,67/5)* : Stabilité financière de l'éditeur assurée. La politique de cycle de vie
      impose des mises à jour régulières des clients et des protocoles de sécurité.
  ],
  "Exchange online est une solution de messagerie structurellement inadaptée au traitement de données souveraines en raison de sa juridiction et de son modèle d'hébergement dans le Cloud, où les clés de chiffrements ne sont pas gérés par le client.",
)

== Évaluation et Conclusion

L’application de notre grille d'évaluation via l'IAS aux briques déployées révèle un score de
souveraineté globalement *critique*.

La bascule vers le *Cloud First* opère un transfert de maîtrise significatif vers l'éditeur
américain Microsoft, concernant à la fois les identités, les données et les clés de chiffrement.

La dépendance identifiée est double :

1. *Dépendance Technologique* : Une adhérence structurelle rendant complexe la reconstruction de
  l'infrastructure sans briques Microsoft.
2. *Dépendance Opérationnelle* : La nécessité quasi-obligatoire d'un accès aux services cloud pour
  administrer le poste au quotidien.

L’autonomie stratégique du poste de travail actuel est, par conséquent, fortement compromise.

== Périmètre de l'étude : Définition du "Poste Bureautique"

Afin de garantir la faisabilité et la pertinence de la recherche d'alternatives, il est nécessaire
de circonscrire strictement le périmètre du "Poste Bureautique".

L'étude se concentrera sur les composants logiciels en interaction directe avec l'utilisateur⸱rice ou
nécessaires à la maintenance du terminal :
- *Système d'exploitation (OS)* : L'environnement d'exécution (remplacement de Windows).
- *Sécurité du Poste* : Protection résidente (@EDR) et mécanismes de durcissement.
- *Suite Bureautique* : Traitement de texte, tableur et présentation.
- *Collaboration & Communication* : Messagerie (Mail/Agenda) et outils de travail collaboratif
  (Chat/Visio).
- *Gestion de parc* : Outils de déploiement, de configuration et de maintien en condition
  opérationnelle.
