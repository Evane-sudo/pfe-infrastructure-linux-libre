#import "../macros.typ": *

== Brique fonctionnelle : Suite Bureautique
#v(0.6em)

Cette section analyse les solutions de suite bureautique compatibles avec un poste de travail
GNU/Linux à grande échelle. L’objectif est de fournir aux utilisateurs une suite de bureautique
complète (éditeur de texte, tableur, présentation), capable de remplacer les solutions propriétaires
telles que *Word*, *Excel* ou *PowerPoint*.

Cette brique est critique pour l’adoption du poste Linux, car elle impacte directement l’expérience
utilisateur quotidienne, la continuité des usages bureautiques, la qualité des documents générés
ainsi que la productivité des collaborateurs.

L’analyse se concentre sur la capacité des solutions à gérer le format des documents existants, à
répliquer l'ensemble des fonctionnalités présentes sur les logiciels actuels, à présenter une
interface moderne et familière pour faciliter le changement de logiciel et garder le savoir-faire
acquis par les utilisateurs.

=== Only Office
#v(0.6em)

Only Office se veut être la solution open-source alternative à la suite office de Microsoft. Elle
reprend son interface en ruban et donne accès aux mêmes fonctionnalités. Son point fort réside dans
sa capacité à parfaitement gérer les formats de documents Microsoft en conservant la mise en page ce
qui garantit une transition plus simple d'un logiciel à l'autre.

#fact-sheet(
  "Only Office",
  "Europe / Lettonie 🇪🇺",
  "AGPLv3 (Cœur libre)",
  "Communautaire. Support professionnel disponible.",
  4.5,
  [
    - *Données (4/5)* : Hébergement On-Premise ou chez un hébergeur européen. Contrôle total des
      données, absence de dépendance Cloud extra-UE. Editeur non français, lié à des entités au
      Royaume-Uni et à Singapour (hors UE).
    - *Gouvernance (1,5/5)* : Société européenne mais holding située à Singapour.
    - *Licence (4/5)* : Cœur sous AGPLv3. Certains modules avancés et le support pour entreprises
      sont proposés sous licence commerciale.
    - *Interopérabilité (5/5)* : Conçu pour être parfaitement compatible avec les fichiers
      Microsoft.
    - *Coût (4/5)* : Solution gratuite en version communautaire. Coûts limités au support et à
      l’exploitation.
    - *Pérennité (3,5/5)* : Largement adopté, fréquemment mis à jour mais développé en grande
      majorité par l'éditeur.
  ],
  "Only Office est la solution la plus adaptée pour passer de Microsoft Office à une suite bureautique open-source. Cette solution permet de garder les documents existants sans problèmes et de conserver le savoir-faire technique des collaborateurs qui retrouveront une interface et des fonctionnalités quasiment identiques. C'est un point crucial pour faciliter la conduite du changement.",
)

=== Synthèse et Recommandation suite bureautique
#v(0.6em)

*Recommandation :* *Only Office* est retenu comme solution cible. Il apparaît comme étant la seule
solution qui permet de réellement réunir tous les critères nécessaires à l'adoption d'une solution :
compatibilité avec les documents existants, interface et fonctionnalités aussi similaires que
possible, large taux d'adoption et support de qualité.

#radar_solutions(
  titre: "Comparatif des solutions de suite bureautique",
  produits: (
    (
      name: "Only Office",
      value: (4, 1.5, 4, 5, 4, 3.5),
      color: "rgb(46, 204, 113)",
    ),
  ),
)
