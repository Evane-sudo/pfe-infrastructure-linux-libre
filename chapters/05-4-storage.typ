#import "../macros.typ": *

== Brique fonctionnelle : Stockage et Partage
#v(0.6em)

Cette section analyse les solutions de stockage et de partage de fichiers destinées à un poste de
travail GNU/Linux à grande échelle. L’objectif est de fournir aux utilisateurs un espace de stockage
centralisé, sécurisé et synchronisé, tout en remplaçant les solutions propriétaires telles que
*OneDrive*, *SharePoint* ou les partages Windows adossés à *Active Directory*.

Cette brique est critique pour l’adoption du poste Linux, car elle impacte directement l’expérience
utilisateur quotidienne, la continuité des usages bureautiques, la collaboration entre agents ainsi
que la souveraineté et la sécurité des données.

L’analyse se concentre sur la capacité des solutions à assurer le stockage, la synchronisation
multi-postes, le partage contrôlé, l’intégration IAM (LDAP / SSO) et la soutenabilité dans un
système d’information 100 % libre.

=== Nextcloud
#v(0.6em)

Nextcloud est une plateforme collaborative libre permettant le stockage, la synchronisation et le
partage de fichiers, avec une interface web moderne et une intégration avancée des services
collaboratifs.

#fact-sheet(
  "Nextcloud",
  "Europe / Allemagne 🇪🇺",
  "AGPLv3 (Cœur libre)",
  "Communautaire. Support professionnel disponible.",
  4.5,
  [
    - *Données (5/5)* : Hébergement On-Premise ou chez un hébergeur européen. Contrôle total des
      données, absence de dépendance Cloud extra-UE.
    - *Gouvernance (4/5)* : Société européenne avec une gouvernance ouverte et une communauté très
      active.
    - *Licence (4/5)* : Cœur sous AGPLv3. Certains modules avancés sont proposés sous licence
      commerciale.
    - *Interopérabilité (5/5)* : Support WebDAV, API REST, intégration native LDAP/SSO et
      intégration bureautique étendue.
    - *Coût (4/5)* : Solution gratuite en version communautaire. Coûts limités au support et à
      l’exploitation.
    - *Pérennité (5/5)* : Large adoption dans le secteur public européen, écosystème mature et
      pérenne.
  ],
  "Nextcloud constitue la solution de référence pour le stockage et le partage dans un poste de travail Linux souverain. Sa couverture fonctionnelle, son ergonomie et son ancrage européen en font une alternative crédible et durable aux solutions cloud propriétaires.",
)

=== Seafile
#v(0.6em)

Seafile est une solution de synchronisation et de partage de fichiers orientée performance, reposant
sur un modèle hybride entre logiciel libre et fonctionnalités propriétaires.

#fact-sheet(
  "Seafile",
  "International",
  "GPLv3 / Propriétaire",
  "Freemium / Licence commerciale",
  3.5,
  [
    - *Données (4/5)* : Déploiement On-Premise possible, mais certaines fonctions avancées peuvent
      dépendre de la version commerciale.
    - *Gouvernance (3/5)* : Dépendance à l’éditeur pour les évolutions majeures.
    - *Licence (2/5)* : Fonctions clés réservées à l’édition commerciale selon les besoins.
    - *Interopérabilité (4/5)* : Clients multiplateformes efficaces, intégration IAM correcte.
    - *Coût (3/5)* : Modèle économique basé sur des licences payantes.
    - *Pérennité (4/5)* : Solution stable mais moins adoptée dans le secteur public européen.
  ],
  "Seafile est performant mais son modèle hybride limite son adéquation à un projet priorisant le logiciel libre et une souveraineté complète.",
)

=== Samba (Serveur de fichiers)
#v(0.6em)

Samba fournit des partages de fichiers via SMB. Il répond à un besoin de partage “classique”, mais
n’apporte pas nativement une expérience moderne de synchronisation et d’accès web.

#fact-sheet(
  "Samba",
  "Communautaire",
  "GPLv3",
  "Communautaire",
  3.0,
  [
    - *Données (5/5)* : Déploiement On-Premise, contrôle total des données.
    - *Gouvernance (4/5)* : Projet communautaire historique et stable.
    - *Licence (5/5)* : GPLv3, libertés logicielles complètes.
    - *Interopérabilité (3/5)* : Excellente compatibilité SMB, mais absence de synchronisation et
      d’interface web natives.
    - *Coût (5/5)* : Gratuit, coûts limités à l’exploitation.
    - *Pérennité (4/5)* : Projet mature, mais orienté partage de fichiers basique.
  ],
  "Samba est adapté à des usages simples de partage, mais insuffisant pour assurer une expérience utilisateur moderne et collaborative à grande échelle.",
)

=== Synthèse et Recommandation Stockage
#v(0.6em)

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Nextcloud*], [*Seafile*], [*Samba*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*],
    score-badge(4.5),
    score-badge(3.5),
    score-badge(3.0),
    [*Licence*], [AGPLv3], [GPLv3 / Pro], [GPLv3],
    [*Orientation*], [Collaboratif], [Performance], [Partage basique],
  ),
  caption: [Comparatif synthétique des solutions de stockage et partage],
)

*Recommandation :* *Nextcloud* est retenu comme solution cible (Note 27/30). Il offre le meilleur
compromis entre expérience utilisateur, intégration IAM, souveraineté des données et pérennité.
*Seafile* et *Samba* sont écartés en raison de leurs limites fonctionnelles ou de leur modèle de
licence.

#radar_solutions(
  titre: "Comparatif des solutions de stockage et partage",
  produits: (
    (
      name: "Nextcloud",
      value: (5, 4, 4, 5, 4, 5),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "Seafile",
      value: (4, 3, 2, 4, 3, 4),
      color: "rgb(52, 152, 219)",
    ),
    (
      name: "Samba",
      value: (5, 4, 5, 3, 5, 4),
      color: "rgb(241, 196, 15)",
    ),
  ),
)

#v(0.6em)
La brique Stockage et Partage repose sur *Nextcloud*, solution libre et européenne offrant un
stockage centralisé, sécurisé et collaboratif. Elle constitue un pilier essentiel de l’expérience
utilisateur et un levier majeur pour l’adoption d’un poste de travail GNU/Linux souverain.
