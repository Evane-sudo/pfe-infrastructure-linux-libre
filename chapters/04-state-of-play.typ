#import "../conf.typ": *

// TODO: Reprendre cette partie pour fait quelque chose de plus rédiger, appliquer l'IAS aux
// différentes briques. Montrer que toutes les briques dépendent de M$ et que ça peut poser pb.

= État des lieux de l'architecture Poste de Travail

Ce chapitre dresse un bilan technique et fonctionnel de l’architecture actuelle du poste de travail.
Il identifie les dépendances critiques et les mécanismes structurants, constituant ainsi le
référentiel indispensable pour explorer des alternatives souveraines.

== Cartographie des briques actuelles

L’infrastructure en place s'inscrit dans une logique d'hybridation, assurant la cohabitation entre
le patrimoine historique *On-Premise* (Active Directory, SCCM, DFS) et les services *Cloud* de
l'écosystème Microsoft (Entra ID, Intune, Microsoft 365).

Cette configuration matérialise la stratégie de transition progressive vers le modèle *Cloud First*
préconisé par l'éditeur. Le schéma ci-dessous illustre les interactions flux entre :
- La *Zone d’Administration* : pilotage, identité, configuration et sécurité.
- La *Zone Utilisateur* : le terminal (Windows 11) comme point d'exécution.
- La *Zone Services* : applications SaaS et services tiers.

#figure(
  image("../assets/schema-gestion-parc-windows.png", width: auto),
  caption: [Schéma
    d’architecture global du poste de travail Windows],
) <schema_gestion_parc_windows>

== Description des blocs fonctionnels

L’analyse détaillée met en évidence une centralité forte de l’écosystème Microsoft, qui agit comme
la colonne vertébrale de l'architecture autour de trois axes majeurs :

=== Zone Administration

Elle constitue le centre névralgique de la gestion du cycle de vie :
- *Identité et authentification* : Socle hybride reposant sur l'Active Directory (ADDS) enrichi par
  Entra ID pour la gestion moderne (SSO, MFA, synchronisation).
- *Gestion de parc (UEM)* : Duo SCCM/MECM pour le déploiement lourd et Intune pour la conformité,
  accompagné de Windows Update for Business (WUfB).
- *Services d'infrastructure* : Services réseaux essentiels (DNS/DHCP, NTP) et infrastructure à clé
  publique (PKI/NDES) pour l'émission des certificats machines et utilisateurs.
- *Pilotage de la Sécurité* : Consoles de gestion des menaces (XDR/SIEM) pilotant les politiques de
  défense (Defender for Endpoint) et la remontée d'alertes.

=== Zone Poste de Travail

Le terminal, standardisé sous *Windows 11*, agrège les politiques de sécurité et de configuration :
- Application des GPO et chiffrement BitLocker.
- Exécution des agents de sécurité (Microsoft Defender, EDR/Antivirus tiers).
- Réception des configurations centralisées et des mises à jour.

=== Zone Services (Cloud & Applications)

L'environnement de travail de l'utilisateur repose désormais majoritairement sur du SaaS :
- *Productivité & Fichiers* : Suite Office 365, OneDrive et DFS pour le stockage.
- *Collaboration* : Teams et Exchange Online pour la communication unifiée.

== Périmètre de l'étude : Définition du "Poste Bureautique"

Afin de garantir la faisabilité et la pertinence de la recherche d'alternatives, il est nécessaire
de circonscrire strictement le périmètre du "Poste Bureautique".

L'étude se concentrera sur les composants logiciels en interaction directe avec l'utilisateur ou
nécessaires à la maintenance du terminal :
- *Système d'exploitation (OS)* : L'environnement d'exécution (remplacement de Windows).
- *Sécurité du Poste* : Protection résidente (EDR) et mécanismes de durcissement.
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

== Évaluation et Conclusion

L’application de notre grille d'évaluation, ainsi que l'application de l’IAS aux briques déployées
révèle un score de souveraineté globalement *critique*.

Malgré la persistance de briques locales (ADDS, SCCM), la bascule vers le *Cloud First* opère un
transfert de maîtrise significatif vers l'éditeur américain Microsoft, concernant à la fois les
identités, les données et les clés de chiffrement.

La dépendance identifiée est double :

1. *Dépendance Technologique* : Une adhérence structurelle rendant complexe la reconstruction de
  l'infrastructure sans briques Microsoft. L'intégration native de "Microsoft Defender" dans l'OS crée
  un verrouillage fort, rendant difficile l'adoption d'une sécurité tierce sans perte fonctionnelle.
2. *Dépendance Opérationnelle* : La nécessité quasi-obligatoire d'un accès aux services cloud pour
  administrer le poste au quotidien.

L’autonomie stratégique du poste de travail actuel est, par conséquent, fortement compromise.
