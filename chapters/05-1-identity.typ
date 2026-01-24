#import "../macros.typ": *

== Brique fonctionnelle : IAM (Identity & Access Management)
#v(0.6em)

Cette section analyse les solutions de gestion des identités et des accès (IAM) destinées à un parc
de postes GNU/Linux à grande échelle. L’objectif est de remplacer les infrastructures propriétaires
de type *Active Directory* par une solution *libre, souveraine et interopérable*, garantissant un
contrôle total des identités et des politiques d’accès.

L’analyse se concentre sur la capacité des solutions à assurer l’authentification centralisée, la
gestion des identités, l’intégration Linux native (LDAP / Kerberos / SSSD) et la soutenabilité dans
un système d’information 100 % libre.

=== FreeIPA
#v(0.6em)

FreeIPA est une solution IAM libre et intégrée combinant annuaire LDAP, authentification Kerberos,
gestion des politiques d’accès et PKI interne. Elle est conçue nativement pour les environnements
GNU/Linux.

#fact-sheet(
  "FreeIPA",
  "International / Communautaire (Soutien Red Hat)",
  "GPLv3 (100 % Libre)",
  "Communautaire. Support professionnel disponible.",
  4.7,
  [
    - *Données (5/5)* : Déploiement On-Premise. Les identités, secrets et journaux restent
      intégralement sous contrôle de l’organisation.
    - *Gouvernance (5/5)* : Projet communautaire mature, soutenu par un acteur industriel sans
      verrou propriétaire.
    - *Licence (5/5)* : GPLv3. Code auditable, modifiable et redistribuable sans restriction.
    - *Interopérabilité (4/5)* : Intégration native avec PAM, SSSD, LDAP et Kerberos. Compatibilité
      AD partielle.
    - *Coût (5/5)* : Licence gratuite. Coûts limités à l’exploitation et au support éventuel.
    - *Pérennité (4/5)* : Solution éprouvée, largement déployée dans des environnements Linux
      critiques.
  ],
  "FreeIPA constitue le socle IAM de référence pour un parc GNU/Linux souverain. Sa couverture fonctionnelle complète et son intégration native en font un choix rationnel et durable, ne concédant que peu de limites sur l’interopérabilité avancée avec les environnements Windows.",
)

=== Samba Active Directory
#v(0.6em)

Samba AD implémente un contrôleur de domaine compatible Active Directory, permettant une transition
progressive depuis des environnements Windows existants.

#fact-sheet(
  "Samba Active Directory",
  "Communautaire / Europe",
  "GPLv3",
  "Communautaire",
  3.6,
  [
    - *Données (5/5)* : Déploiement On-Premise. Aucun transfert de données hors SI.
    - *Gouvernance (4/5)* : Projet communautaire ancien et stable.
    - *Licence (5/5)* : GPLv3. Libertés logicielles complètes.
    - *Interopérabilité (5/5)* : Compatibilité Active Directory quasi complète.
    - *Coût (4/5)* : Gratuit mais administration plus complexe.
    - *Pérennité (4/5)* : Projet historique, largement éprouvé.
  ],
  "Samba AD est pertinent dans un contexte de migration progressive depuis Active Directory. Toutefois, sa complexité et son orientation Windows le rendent moins adapté à un parc Linux-only souverain.",
)

=== OpenLDAP + Kerberos
#v(0.6em)

L’association OpenLDAP et Kerberos constitue une approche modulaire offrant une grande flexibilité,
au prix d’une forte complexité opérationnelle.

#fact-sheet(
  "OpenLDAP + Kerberos",
  "Communautaire",
  "BSD / MIT",
  "Communautaire",
  3.2,
  [
    - *Données (5/5)* : Contrôle total des données et des secrets.
    - *Gouvernance (4/5)* : Projets stables mais fragmentés.
    - *Licence (5/5)* : Licences permissives.
    - *Interopérabilité (4/5)* : Standards LDAP/Kerberos respectés.
    - *Coût (4/5)* : Gratuit mais coûteux en exploitation.
    - *Pérennité (3/5)* : Dépend fortement de l’expertise interne.
  ],
  "Cette approche est puissante mais inadaptée à un projet visant la simplicité, la maintenabilité et l’industrialisation rapide.",
)

=== Synthèse et Recommandation IAM
#v(0.6em)

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*FreeIPA*], [*Samba AD*], [*OpenLDAP*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*], score-badge(4.7), score-badge(3.6), score-badge(3.2),
    [*Licence*], [GPLv3], [GPLv3], [BSD/MIT],
    [*Orientation*], [Linux natif], [Transition AD], [Expertise interne],
  ),
  caption: [Comparatif synthétique des solutions IAM],
)

*Recommandation :* *FreeIPA* est retenue comme solution IAM cible (Note 28/30). Elle offre le
meilleur compromis entre sécurité, souveraineté, intégration Linux et simplicité opérationnelle.
*Samba AD* reste envisageable dans un contexte de coexistence Active Directory, tandis que
*OpenLDAP + Kerberos* est écarté en raison de sa complexité.

#radar_solutions(
  titre: "Comparatif des solutions IAM",
  produits: (
    (
      name: "FreeIPA",
      value: (5, 5, 5, 4, 5, 4),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "Samba AD",
      value: (5, 4, 5, 5, 4, 4),
      color: "rgb(52, 152, 219)",
    ),
    (
      name: "OpenLDAP",
      value: (5, 4, 5, 4, 4, 3),
      color: "rgb(241, 196, 15)",
    ),
  ),
)

#v(0.6em)
La brique IAM repose sur *FreeIPA*, solution libre et souveraine combinant gestion des identités,
authentification Kerberos et PKI intégrée. Elle constitue le *socle technique structurant* du
système d’information, conditionnant l’accès aux postes, aux services et aux applications, et
garantissant la cohérence globale du parc GNU/Linux.
