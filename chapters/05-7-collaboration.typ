#import "../macros.typ": *

== Brique fonctionnelle : Collaboration
#v(0.6em)

Cette section analyse les solutions de collaborations libres sous Linux. Elle vise à trouver des
alternatives à Teams ou Slack.

Cette brique est critique car son bon fonctionnement est essentiel pour la productivité de
l'ensemble des équipes et son choix définit en grande partie le niveau de confidentialité et la
sécurité des données échangées au quotidien.

L'analyse se portera donc sur le fonctionnement, la facilité de prise en main, la qualité des appels
audio et vidéo ainsi que la sécurité des données.

=== Private Discuss
#v(0.6em)

Private Discuss est la seule solution propriétaire de la liste et la solution actuellement en place
chez EDF sur une partie des postes. Il s'agit d'un produit français privé très accés sur la
sécurité. Sa nature de produit propriétaire en fait une solution clé en main qui évite la difficulté
d'avoir à mettre en place et gérer une solution open source. Cependant, cela implique une certaine
dépendance à l'éditeur.
#fact-sheet(
  "Private Discuss",
  "France",
  "Propriétaire",
  "License SaaS classique",
  3,
  [
    - *Données (5/5)* : Hébergement On-Premise ou chez un hébergeur français. La sécurité des
      données est le coeur de la solution.
    - *Gouvernance (2,5/5)* : Société française mais gouvernance purement privée et roadmap à la
      discrétion de l'éditeur.
    - *Licence (0/5)* : Il s'agit d'une solution propriétaire et don fermée.
    - *Interopérabilité (4/5)* : L'éditeur fournit des API REST documentées, la solution est
      agnostique en terme d'OS et il existe une procédure d'export manuelle des données.
    - *Coût (2,5/5)* : Cette solution est payante sous forme de licenses classiques aux prix fixes.
    - *Pérennité (4/5)* : L'éditeur maintient et continue de développer le produit, ils disposent
      d'un nombre suffisant de contracts et de gros comptes pour assurer la pérennité de
      l'entreprise.
  ],
  "Private Discuss est une solution très forte sur la sécurité (AS1 et AS2), idéale pour les entreprises ayant des besoins de confidentialité extrêmes (OIV, secteur Défense, COMEX).
  Cependant, dans l'optique d'une migration vers Linux et l'open source, elle présente une limite majeure : sa nature de logiciel propriétaire la rend dépendante de son éditeur",
)

=== Element (Matrix)
#v(0.6em)

Element est le client pour le protocole d'échange de données Matrix développé par les développeurs
de Matrix eux-même. Il s'agit d'une solution open source au design moderne et aux fonctionnalités
complètes. Le fait qu'il repose sur le protocole Matrix le rend particulièrement sûr.

#fact-sheet(
  "Element",
  "UK",
  "Open source",
  "License support entreprise",
  4.5,
  [
    - *Données (3,5/5)* : Hébergement On-Premise ou chez un hébergeur au choix, chiffrement, mais
      éditeur anglais.
    - *Gouvernance (3,5/5)* : Société basée au Royaume-Unis mais développement très participatif et
      possibilité de fork très simple.
    - *Licence (5/5)* : Il s'agit d'une solution open source libre.
    - *Interopérabilité (5/5)* : L'interopérabilité est le but premier de la solution : pouvoir
      communiquer avec n'importe qui, peu importe la méssagerie qu'il utilise.
    - *Coût (4,5/5)* : La version entreprise est une license payante qui donne accès au support.
    - *Pérennité (4,5/5)* : L'éditeur maintient et continue de développer le produit, ils disposent
      d'un nombre suffisant de contracts et de gros comptes pour assurer la pérennité de
      l'entreprise. De plus, la solution est open source, collaborative, et il existe déjà un grand
      nombre de forks.
  ],
  "Element (Matrix) privilégie l'ouverture et l'interopérabilité : c'est la solution reine pour les organisations qui doivent communiquer de manière sécurisée et décentralisée avec des partenaires externes ou d'autres entités.",
)

=== Nextcloud Talk
#v(0.6em)

Nextcloud Talk est une solution de communication open source qui étend la workplace Nextcloud. Il
s'agit d'une excellente solution particulièrement simple à mettre en place si Nextcloud est déjà la
solution choisie pour la brique "workplace" ou "stockage".

#fact-sheet(
  "Nextcloud Talk",
  "Allemagne",
  "Open source",
  "License support entreprise",
  5,
  [
    - *Données (4,5/5)* : Hébergement On-Premise ou chez un hébergeur au choix, chiffrement, éditeur
      européen.
    - *Gouvernance (4,5/5)* : Société basée en Allemagne, développement très participatif et
      communauté très active.
    - *Licence (5/5)* : Il s'agit d'une solution open source libre.
    - *Interopérabilité (5/5)* : Agnostique et nativement intégrée à Nextcloud.
    - *Coût (5/5)* : La version entreprise est une license payante qui donne accès au support et est
      optionelle.
    - *Pérennité (4,5/5)* : L'éditeur maintient et continue de développer le produit, ils disposent
      d'un nombre suffisant de contracts et de gros comptes pour assurer la pérennité de
      l'entreprise. De plus, la solution est open source et collaborative.
  ],
  "Nextcloud Talk est le choix de la proximité et de l'intégration : si l'équipe utilise déjà Nextcloud pour ses fichiers, Talk s'impose naturellement pour centraliser les échanges internes sans multiplier les outils",
)

=== Synthèse et Recommandation Collaboration
#v(0.6em)

*Recommandation :* *Aucune* n'est retenue comme solution cible. Le choix revient à l'entreprise et
dépendra de ses priorités. Toutes les solutions citées sont viables et de qualité. Nextcloud Talk et
Element sont des solutions de choix qui nous mettons en avant pour leurs designs modernes et proches
des solutions couramment utilisées, ainsi que pour leur sécurité et souveraineté.

#radar_solutions(
  titre: "Comparatif des solutions de collaboration",
  produits: (
    (
      name: "Private Discuss",
      value: (5, 2.5, 0, 4, 2.5, 4),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "Element",
      value: (3.5, 3.5, 5, 5, 4.5, 4.5),
      color: "rgb(217, 70, 239)",
    ),
    (
      name: "Nextcloud Talk",
      value: (4.5, 4.5, 5, 5, 5, 4.5),
      color: "rgb(52, 152, 219)",
    ),
  ),
)
