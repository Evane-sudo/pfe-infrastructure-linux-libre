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
- La zone d’administration : matérialisant l'environnement géré par les administrateur⸱ice⸱s
  (identité, mécanismes de gouvernance, ...).
- La zone poste de travail : matérialisant l'environnement numérique manipulé par les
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

=== Gestion de Parc (Maintien en Condition Opérationnelle)

Ce bloc assure le cycle de vie technique du poste de travail. Il remplit trois fonctions clés :
- L'*enrôlement* initial du matériel dans le système d'information.
- La *configuration* des paramètres du système d'exploitation (stratégies de sécurité, réglages).
- La *distribution* des mises à jour logicielles et des correctifs de sécurité (Patch Management).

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

=== Applications (Outillage Métier)

Ce bloc représente la couche de productivité. Son rôle est de mettre à disposition les exécutables
nécessaires au travail quotidien. L'enjeu théorique est ici la *gestion des conteneurs applicatifs*
: comment livrer, isoler et mettre à jour une application (bureautique ou métier) de manière fiable
sur des milliers de terminaux.

=== Sécurité
Ce bloc agit directement sur le poste. Il assure :
- L'*intégrité du système* via le chiffrement du disque (protection contre le vol physique).
- La *surveillance comportementale* (@EDR) pour détecter et bloquer les processus malveillants en
  temps réel.
- Le *filtrage des flux* entrants et sortants (Firewall local).

=== Collaboration
// TODO: retravailler cette partie
Ce bloc fonctionnel a pour rôle de :
- Messagerie instantanée
- Communication par mail

== Évaluation et Conclusion

L’application de notre grille d'évaluation, ainsi que l'application de l’IAS aux briques déployées
révèle un score de souveraineté globalement *critique*.

Malgré la persistance de briques locales (ADDS, SCCM), la bascule vers le *Cloud First* opère un
transfert de maîtrise significatif vers l'éditeur américain Microsoft, concernant à la fois les
identités, les données et les clés de chiffrement.

La dépendance identifiée est double :

1. *Dépendance Technologique* : Une adhérence structurelle rendant complexe la reconstruction de
  l'infrastructure sans briques Microsoft. L'intégration native de "Microsoft Defender" dans l'OS
  crée un verrouillage fort, rendant difficile l'adoption d'une sécurité tierce sans perte
  fonctionnelle.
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

*Hors Périmètre :*

Les couches d'infrastructure basse et de gestion des identités ne font pas partie de cette étude
comparative. Ainsi, l'annuaire d'entreprise (*Identity Access Management* - IAM, AD/Entra ID), les
services réseaux (DNS, DHCP) et la gestion des certificats (PKI) sont considérés comme des prérequis
existants auxquels la nouvelle solution devra s'interfacer.
