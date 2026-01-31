#import "../macros.typ": *

== Environnements de bureau

L'environnement de bureau est l'élément qui fait le lien entre l'utilisateur·ice et le système
d'exploitation. C'est l'interface graphique qui gère les fenêtres, la barre des tâches, le menu de
démarrage, les icônes et les préférences d'affichage.

Dans le cadre d'une migration depuis Windows, le choix de l'environnement de bureau est un facteur
critique d'acceptation du changement. Les utilisateur·ice·s ont des réflexes musculaires et visuels
qui se sont ancrées sur plusieurs années. Par exemple, ils ont l'habitude de trouver le menu
"Démarrer" en bas à gauche, la zone de notification en bas à droite, et une gestion des fenêtres
spécifique à Windows. Une rupture trop brutale avec ces habitudes peut entraîner une perte de
productivité et un rejet de la solution libre choisie pour la migration.

Nous avons sélectionné des environnements de bureau de l'écosystème Linux qui sont capables
d'adopter une interface similaire à celle de Windows, certains nativement, d'autres avec de la
configuration.

=== KDE Plasma

KDE Plasma est l'un des environnements de bureau les plus anciens et matures de l'écosystème libre.
Il est développé par une communauté internationale, ancrée légalement dans une organisation à but
non lucratif basée en Allemagne. Plasma est réputé pour sa modularité : il peut ressembler à
Windows, à macOS, ou à quelque chose d'unique.

#fact-sheet(
  "KDE Plasma",
  "Allemagne 🇩🇪",
  "GPLv2",
  "Dons",
  88,
  [
    - *Maîtrise des données & Juridiction (3/5) :* Le projet KDE est représenté légalement par
      l'association à but non lucratif KDE e.V. basée en Allemagne.
    - *Gouvernance (5/5) :* KDE e.V. est une association à but non lucratif, et n'a donc pas
      d'actionnaires. Le développement de KDE Plasma est communautaire et transparent. Les décisions
      sont prises collectivement par la communauté.
    - *Licence (5/5) :* KDE Plasma est sous licence libre GPLv2. Son code source est accessible
      publiquement, et la GPL garantit le droit de le modifier et de le redistribuer librement.
    - *Interopérabilité (5/5) :* KDE Plasma fonctionne sur la plupart des distributions Linux, et
      sur les distributions BSD. Il repose sur le framewrok graphique Qt, qui offre des API
      documentées et stables pour le développement d'outils pouvant intéragir avec l'environnement
      graphique.
    - *Coût (5/5) :* KDE Plasma est gratuit et vise à le rester. Il est publiquement documenté sous
      plusieurs formes : manuels, pages sur le wiki KDE UserBase, et catégorie dédiée sur le forum
      de KDE. Le framework graphique Qt sur lequel repose Plasma, est documenté et très répandu. Une
      ESN quelconque peut facilement être capable de développer des widgets spécifiques pour Plasma.
    - *Pérennité (3,5/5) :* La communauté KDE est un regroupement international de plusieurs
      milliers de membres, développant activement leurs différents produits, dont Plasma. Le projet
      KDE est financé par des dons individuels, ainsi que par le parrainage de plusieurs entreprises
      telles que Canonical, Google, et SUSE, sans dépendance unique sur un sponsor spécifique.
      Malgré sa richesse visuelle, Plasma a une consommation de ressources relativement bien
      optimisée. Il peut tourner sur du matériel ancien. Les versions majeures n'ont plus de LTS
      depuis la version 6, et les versions mineures ne sont maintenues que pendant 4 mois chacune.
  ],
  "KDE Plasma est un bon choix en matière de souveraineté européenne, car représenté par une organisation siégeant en Allemagne. Pour la migration, c'est un produit flexible : il est possible de lui donner une apparence visuelle très similaire à Windows 10 ou 11, afin de familiariser rapidement les utilisateur·ice·s. L'un de ses possibles défauts est la multiplicité des options, qui peut perdre un·e utilisateur·ice s'aventurant profondément dans les menus de configuration. Cet aspect peut être mitigé par la fonctionnalité Kiosk, permettant de verrouiller l'accès à certaines configurations.",
)

=== GNOME

GNOME est l'environnement de bureau par défaut de la plupart des grandes distributions Linux
d'entreprise (RHEL, SLES, Ubuntu, Debian). Il propose une approche ergonomique unique, axée sur la
simplicité. Son apparence par défaut est différente de celle de Windows, mais cela peut être remédié
par son système d'extensions, permettant de modifier son interface.

#fact-sheet(
  "GNOME",
  "États-Unis 🇺🇸",
  "GPLv2",
  "Dons",
  77,
  [
    - *Maîtrise des données & Juridiction (0/5) :* Le projet GNOME est porté par la fondation GNOME,
      basée aux États-Unis.
    - *Gouvernance (5/5) :* La fondation GNOME est une organisation à but non lucratif, et n'a donc
      pas d'actionnaires. La gouvernance est transparente. la plupart des décisions sont prises de
      façon informelle et collaborative entre les contributeurs. Ces derniers ont aussi un droit de
      vote dans les élections des membres du conseil d'administration, conférant à chacun un pouvoir
      d'influence la direction globale du projet.
    - *Licence (5/5) :* GNOME est sous licence libre GPLv2. Son code source est accessible
      publiquement, et la GPL permet sa modification et sa redistribution.
    - *Interopérabilité (5/5) :* GNOME fonctionne sur la plupart des distributions Linux, et il est
      même l'environnement de bureau par défaut de la plupart des distributions majeures. Il repose
      sur le framework graphique GTK, qui dispose d'API documentées et stables permettant
      d'intéragir avec les éléments graphiques.
    - *Coût (5/5) :* GNOME est gratuit et est projeté pour le rester. Sa documentation est large et
      publiquement accessible. La communauté d'entraide est également active sur le forum officiel.
      GNOME étant l'environnement de bureau le plus utilisé dans les distributions Linux
      professionnelles, il est maîtrisé par les ESN.
    - *Pérennité (3/5) :* Le projet GNOME reçoit annuellement des contributions d'environ 1 000
      contributeur⸱rice⸱s réparti⸱e⸱s internationalement. Il est financé par des dons individuels,
      ainsi que par plusieurs organisations via son programme d'adhésion au conseil consultatif,
      comprenant entre autres Canonical, Debian, Google, Red Hat, SUSE, sans dépendance unique sur
      une organisation donnée.
  ],
  "GNOME est le choix du standard industriel, massivement déployé dans l'écosystème Linux. Par défaut, son ergonomie est déroutante pour un·e utilisateur·ice de Windows. Cependant, il existe des extensions, comme \"Dash to Panel\", \"Arc Menu\", ou les extensions de ZorinOS, qui permettent de transformer GNOME pour offrir une expérience proche de celle de Windows. Cela ajoute malgré tout une dépendance sur des extensions tierces qui se doivent d'être maintenues sur le long terme par leurs développeur⸱euse⸱s, sous peine de problèmes de compatibilité avec les nouvelles versions majeures de GNOME.",
)

=== Cinnamon

Cinnamon est un environnement de bureau issu d'un fork de GNOME 3. Il a été créé par l'équipe de la
distribution Linux Mint, avec comme objectif de conserver une ergonomie traditionnelle de bureau,
comme c'était le cas pour GNOME avant la refonte de son interface.

#fact-sheet(
  "Cinnamon",
  "Irlande 🇮🇪",
  "GPLv2",
  "Dons",
  85,
  [
    - *Maîtrise des données & Juridiction (3/5) :* Cinnamon est porté par Linux Mint, une communauté
      ouverte et indépendante, qui perçoit ses dons à travers l'entreprise irlandaise Linux Mint
      Ltd.
    - *Gouvernance (4/5) :* Linux Mint est un projet communautaire indépendant, soutenu par des dons
      perçus à travers Linux Mint Ltd. Le projet n'a pas d'actionnaires. Les développements sont
      pilotés par les contributeurs du projet, en tenant compte des idées de la communauté.
    - *Licence (5/5) :* Cinnamon est sous licence libre GPLv2. Son code source est accessible
      publiquement, et la GPL permet de le modifier et de le redistribuer.
    - *Interopérabilité (5/5) :* Cinnamon fonctionne sur la plupart des distributions Linux, et
      aussi sur les distributions BSD. En tant que fork de GNOME, il est construit avec le framework
      graphique GTK, qui offre des API documentées et stables pour intéragir avec les éléments
      graphiques.
    - *Coût (5/5) :* Cinnamon est gratuit et a pour but de le rester. Sa documentation est moins
      étoffée que celles de GNOME et KDE Plasma, mais elle reste présente et publiquement
      accessible. Le forum de Linux Mint possède aussi des catégories dédiées à Cinnamon. Moins
      d'ESN sont spécialisées sur Cinnamon que sur GNOME et Plasma, mais la base technologique reste
      standard (GTK), et la documentation est présente.
    - *Pérennité (3,5/5) :* L'équipe de développement de Cinnamon ne comporte qu'une dizaine de
      membres, mais elle est active et les mises à jour sont régulières. La communauté apport aussi
      ses contributions au projet. Linux Mint reçoit environ 40 000\$ de dons mensuels de la part de
      nombreux individus, et de la part de plusieurs organisations via son programme de parrainage,
      comprenant entre autres Datadog et eukhost, sans dépendance à un donateur spécifique. La
      consommation de ressources de Cinnamon est relativement faible, mais il existe malgré tout des
      alternatives encore plus légères. Les nouvelles versions de Cinnamon sont alignées avec celles
      de Linux Mint, et sont donc maintenues en LTS pendant 3 ans.
  ],
  "Cinnamon est choix pragmatique disposant de plusieurs avantages : son ergonomie est proche de celle de Windows, ses menus de configurations sont moins riches et plus épurés que ceux de KDE Plasma, et sa stabilité est exemplaire, plus forte que celle de GNOME et Plasma. Ces avantages sont nuancés par une présence un peu moins prononcée dans l'écosystème Linux, avec une documentation moins étoffée, une équipe de développement plus petite, et des financements moins conséquents.",
)

=== Synthèse et recommandation

*Recommandation :* KDE Plasma est la solution recommandée. Son score IAS est le plus élevé. Côté
souveraineté, son siège est en Allemagne, sa juridiction est donc européenne. Côté technique, c'est
l'une des propositions les plus légères et configurables. Plasma peut être configuré nativement pour
avoir une interface semblable à celle de Windows, ce qui est un point non négligeable dans le
contexte d'une migration. Si la problématique prioritaire est la stabilité et la possibilité de
déploiement sans configuration, alors Cinnamon est une bonne alternative. Elle est aussi européenne
et légère en ressources. Enfin, si la standardisation avec facilité de support entreprise est
nécessaire, alors GNOME peut être un choix pertinent. Bien que son siège soit américain, sa
robustesse lui a permis de s'imposer comme la solution la plus répandue dans l'écosystème. Il faudra
néanmoins prévoir un effort de configuration via des extensions pour adapter son ergonomie aux
habitudes des utilisateur⸱rice⸱s venant de Windows.

#radar_solutions(
  titre: "Comparatif des environnements de bureau",
  produits: (
    (name: "KDE Plasma", value: (3, 5, 5, 5, 5, 3.5), color: "#2ecc71"),
    (name: "GNOME", value: (0, 5, 5, 5, 5, 3), color: "#ff0000"),
    (name: "Cinnamon", value: (3, 4, 5, 5, 5, 3.5), color: "#3498db"),
  ),
)
