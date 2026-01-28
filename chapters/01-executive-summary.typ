= Résumé exécutif

Cette étude cherche à dresser un état des lieux de la dépendance technologique liée au poste de
travail Windows et propose une trajectoire de migration vers un environnement souverain, basée sur
grille d'analyse évaluant l'autonomie stratégique de l'organisation par rapport aux alternatives
éprouvées présentes sur le marché.

== Contexte

L'hégémonie des géants du numérique, couplée à l'instabilité géopolitique actuelle, impose une
réévaluation de la stratégie numérique des organisations. La dépendance aux technologies
propriétaires américaines n'est plus un choix technique, mais un risque avéré pour les organisations
européennes.

Tout d'abord, sur le plan juridique, l'extraterritorialité du droit américain, incarnée par le Cloud
Act et les procédures FISA, constitue un risque permanent de captation des données. Les autorités
américaines disposent d'un levier légal pour accéder aux informations hébergées par leurs
entreprises, rendant inopérante la seule garantie de la localisation physique des données sur le sol
européen.

Cette insécurité s'accompagne d'une vulnérabilité géopolitique croissante, remettant en cause les
stratégies "Cloud First" de la dernière décennie. Les infrastructures numériques étant désormais
utilisées comme leviers de politique étrangère via des sanctions ou restrictions de services, la
continuité d'activité de l'organisation ne saurait reposer sur des acteurs soumis à ces aléas
diplomatiques.

Enfin, cette trajectoire technologique contredit frontalement les engagements de Responsabilité
Sociétale des Entreprises (RSE) face à l'urgence écologique. La transition forcée vers Windows 11
illustre cette dérive en générant une obsolescence artificielle pour près de 400 millions de
terminaux fonctionnels, imposant un renouvellement matériel massif incompatible avec les impératifs
de sobriété numérique.

== Diagnostic : Le Poste de Travail

L'analyse de l'architecture actuelle autour du poste de travail Windows, révèle une stratégie
d'hybridation imposée par l'éditeur Microsoft. Ce verrouillage opère un transfert de maîtrise
significatif : les identités, les données et les clés de chiffrement échappent progressivement au
contrôle de l'organisation. L'autonomie stratégique de l'organisation autour du poste de travail
Windows actuel est jugée "fortement compromise".

== Méthodologie d'Évaluation

Pour évaluer le choix d'alternatives sur des critères mesurables, une méthodologie rigoureuse a été
construite, nous l'avons nommée *@IAS*. Cet indice permet d'évaluer chaque solution sur 100 points à
travers six dimensions/piliers :

1. *AS1 | Maîtrise des données & Juridiction* : Sommes-nous protégés contre l'ingérence d'États
  tiers ? (Analyse de la nationalité, de l'hébergement et du chiffrement).
2. *AS2 | Gouvernance* : Qui décide du futur de nos outils ? (Structure de l'éditeur, transparence
  de la feuille de route et contrôle de l'actionnariat).
3. *AS3 | Licence & Ouverture* : Avons-nous le droit de voir, modifier et repartir avec le code ?
  (Nature de la licence et accessibilité du code source).
4. *AS4 | Interopérabilité & Réversibilité* : Pouvons-nous changer de solution sans douleur ? (Usage
  de standards ouverts, qualité des API et facilité d'export des données).
5. *AS5 | Coût & Support* : Maîtrisons-nous les coûts totaux de la solution ? (Modèle de facturation
  et existence d'un écosystème d'experts autour de la solution).
6. *AS6 | Pérennité & Sobriété* : La solution est-elle durable et responsable ? (Dynamisme de la
  communauté, diversité des financements et éco-conception).

== Stratégie de mise en œuvre

La trajectoire de migration étudiée s'appuie sur la sélection des solutions ayant obtenu les
meilleurs scores d'@IAS et tire les enseignements des précédents historiques, qu'il s'agisse des
succès (Gendarmerie Nationale) ou des échecs (Ville de Munich).

L'analyse de ces retours d'expérience met en lumière une condition _sine qua non_ de réussite : la
nécessité d'un sponsor fort au niveau de la Direction Générale. La migration vers un environnement
souverain est une transformation culturelle plus que technique ; elle exige un portage politique
inébranlable pour légitimer la démarche et surmonter la résistance au changement.

Fort de ce soutien, le déploiement opérationnel d'un poste de travail souverain se doit d'écarter
toute approche brutale au profit d'une stratégie progressive sur le temps long, structurée en quatre
phases :

1. *Sanctuarisation du socle applicatif commun* : Découplage des usages et du système d'exploitation
  par le déploiement prioritaire des logiciels à haut score IAS (Firefox, Thunderbird,
  LibreOffice/OnlyOffice) sur le parc Windows existant.

2. *Validation par la preuve (POC)* : Mise en œuvre sur un périmètre volontaire permettant de
  valider l'intégration technique du poste souverain.

3. *Industrialisation par opportunité* : Déploiement du système souverain avec le cycle naturel de
  renouvellement du matériel, rendant la transition techniquement fluide et budgétairement neutre.
  Il est toujours possible de demander à conserver un poste Windows.

4. *Inversion de la norme* : Le poste souverain devient le standard par défaut de l'organisation.
  L'attribution d'un poste Windows devient une exception, qui doit être formellement justifiée par
  des impératifs métiers bloquants.
