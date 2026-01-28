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
  utilisateur⸱ice⸱s (applications, suite bureautique, collaboration, ...).

#figure(
  image("../assets/schema-gestion-parc-windows.png", width: auto),
  caption: [Schéma d’architecture global du poste de travail Windows],
) <schema_gestion_parc_windows>

== Découpage en briques fonctionnelles

Nous pouvons identifier sept blocs logiques permettant de représenter les briques fonctionnelles
essentielles s'architecturant autour d'un poste de travail.

=== Identité et Conformité

Ce bloc a pour rôle de :

- *Authentifier* les utilisateur⸱ice⸱s et les machines.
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
  "Entra ID est le choix de la 'Facilité & Intégration'. Techniquement irréprochable et champion des standards d'authentification. Cependant, son score de souveraineté est critique : confier les clés de l'identité numérique à un acteur soumis à une juridiction extra-européenne expose mécaniquement tout le système d'information.",
)

=== Gestion de Parc (Maintien en Condition Opérationnelle)

Ce bloc assure le cycle de vie technique du poste de travail. Il remplit trois fonctions clés :
- L'*enrôlement* initial du matériel dans le système d'information.
- La *configuration* des paramètres du système d'exploitation (stratégies de sécurité, réglages).
- La *distribution* des mises à jour logicielles et des correctifs de sécurité (Patch Management).

*Windows 11 :* #score-badge(28)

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
    - *Coût (3/5)* : Souvent inclus dans les bundles (E3/E5), créant un effet d'aubaine, mais le
      coût réel est élevé et captif.
    - *Pérennité (3,5/5)* : Solidité financière maximale. Empreinte carbone élevée due à la
      communication constante appareils-cloud.
  ],
  "Intune est le choix de la 'Convergence'. C'est la solution la plus fluide pour gérer un parc Windows. Cependant, c'est aussi celle qui verrouille le plus le client : la sortie est techniquement douloureuse (réenrôlement des postes) et juridiquement, le parc entier passe sous pavillon américain.",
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
- Le *stockage personnel synchronisé*, permettant la mobilité de l'utilisateur⸱ice (accès aux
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
  "OneDrive est le choix de la 'Productivité'. Il offre une expérience utilisateur fluide et repose sur des formats de fichiers standards, ce qui limite le verrouillage technique sur la donnée brute. Cependant, la souveraineté juridique est nulle et la dépendance aux fonctionnalités collaboratives (co-édition, liens de partage) crée un frein puissant à la sortie.",
)

*Analyse :*
#text(style: "italic")[
  Le stockage des données sur des clouds publics (Microsoft) pose des problèmes majeurs de
  juridiction et de confidentialité (chiffrement géré par l'hébergeur).
]

=== Applications (Outillage Métier)

Ce bloc représente la couche de productivité. Son rôle est de mettre à disposition les exécutables
nécessaires au travail quotidien.

*Suite bureautique Microsoft :* #score-badge(30)

*Analyse :*
#text(style: "italic")[
  Dépendance forte au format propriétaire (MSIX/Win32).
  // Compléter ici avec la note et l'analyse spécifique...
]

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
  "Microsoft Defender est le choix de la 'Performance'. Régulièrement classé leader mondial pour sa capacité de détection et sa facilité de gestion. C'est un standard de fait. Cependant, son score de souveraineté est faible : l'analyse des menaces en temps réel implique l'envoi de métadonnées critiques vers une infrastructure sous juridiction américaine.",
)

*Analyse :*
#text(style: "italic")[
  L'intégration de Defender crée une "boîte noire" qui exfiltre des métadonnées comportementales
  vers le cloud de l'éditeur pour analyse.
  // Compléter ici avec la note et l'analyse spécifique...
]

=== Collaboration

Ce bloc fonctionnel est devenu le point d'entrée principal de l'environnement de travail numérique.
Il agrège :
- *Les échanges synchrones* : Messagerie instantanée, visioconférence et téléphonie.
- *Les échanges asynchrones* : Messagerie électronique classique (Mail) et gestion de temps
  (Agenda/Calendrier).
- *La co-édition* : Capacité à travailler à plusieurs en temps réel sur le même document.

*Teams :* #score-badge(30)

*Exchange online :* #score-badge(41)

*Analyse :*
#text(style: "italic")[
  //TODO: faire mieux
]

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

L'étude se concentrera sur les composants logiciels en interaction directe avec l'utilisateur⸱ice ou
nécessaires à la maintenance du terminal :
- *Système d'exploitation (OS)* : L'environnement d'exécution (remplacement de Windows).
- *Sécurité du Poste* : Protection résidente (@EDR) et mécanismes de durcissement.
- *Suite Bureautique* : Traitement de texte, tableur et présentation.
- *Collaboration & Communication* : Messagerie (Mail/Agenda) et outils de travail collaboratif
  (Chat/Visio).
- *Gestion de parc* : Outils de déploiement, de configuration et de maintien en condition
  opérationnelle.
