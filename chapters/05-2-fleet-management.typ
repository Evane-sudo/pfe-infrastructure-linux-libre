#import "../macros.typ": *

== Systèmes d'exploitation pour les postes utilisateurs

Le système d'exploitation est le socle de la pile logicielle d'un poste utilisateur. C'est le
composant dont le choix mérite le plus de considération, car la migration de tout un parc
informatique est une opération souvent trop coûteuse pour être effectuée plus d'une fois.

L'élément principal de tout OS est son noyau. Dans l'écosystème des OS libres, il existe trois
principales familles de noyaux monolithiques : Linux, BSD, et Solaris. Il existe également des
noyaux avec une architecture micro-kernel, tel que GNU Hurd. Dans cette section, nous considérons
uniquement des OS basés sur le noyau Linux, car il dispose de l'écosystème le plus riche et mature,
avec la plus large compatibilité matérielle.

Chaque distribution Linux se distingue par la vision et les choix de ses mainteneurs :
- la façon dont sont articulés l'ensemble des paquets logiciels peut différer ;
- certains paquets logiciels peuvent être nativement installés, parfois avec des personnalisations
  importantes ;
- les configurations par défaut sont souvent très différentes ;
- les garanties données en termes de stabilité des mises à jour et d'interopérabilité des paquets
  sont variables.

Concernant ce dernier point, nous avons choisi d'écarter les distributions suivant un modèle de mise
à jour continue par rolling release, notamment toutes celles basées sur Arch Linux. Le risque
d'instabilité non maîtrisé de cette approche nous semble être trop coûteux opérationnellement pour
envisager des déploiements à grande échelle. Inversement, les distributions suivant un modèle de
mises à jour ponctuelles par releases versionnées paraissent appropriées. Ce fonctionnement permet
de concentrer temporellement les risques et efforts liés aux montées de versions, et de bénéficier
de stabilité le reste du temps. Ce modèle n'empêche pas de continuer à recevoir les correctifs de
sécurité des différents paquets logiciels, car ceux-ci sont typiquement rétroportés par les
mainteneurs des distributions Linux. Dans ce cas de figure, un facteur de décision important est la
durée pendant laquelle chaque version de l'OS est maintenue et continue de recevoir des correctifs.
Selon les éditeurs et les versions, cette durée peut s'étendre de plusieurs mois à plusieurs années.
Plus elle est longue, plus la stabilité du parc informatique et la marge de manœuvre pour les
montées de version sont grandes.

#let debian = make-product((
  name: "Debian",
  vendor: "The Debian Project",
  origin: "Internationale 🌍",
  license: "DFSG",
  business-model: "Dons",
  ias: (
    pillars: (
      jurisdiction: 3,
      governance: 5,
      openness: 5,
      interoperability: 5,
      support: 5,
      sustainability: 5,
    ),
  ),
))

#let opensuse = make-product((
  name: "openSUSE",
  vendor: "SUSE Software Solutions",
  origin: "Allemagne 🇩🇪 / Suède 🇸🇪",
  license: "GPLv2",
  business-model: "Parrainage",
  ias: (
    pillars: (
      jurisdiction: 3,
      governance: 2.7,
      openness: 5,
      interoperability: 5,
      support: 5,
      sustainability: 4.5,
    ),
  ),
))

#let fedora = make-product((
  name: "Fedora",
  vendor: "Red Hat",
  origin: "États-Unis 🇺🇸",
  license: "MIT",
  business-model: "Parrainage",
  ias: (
    pillars: (
      jurisdiction: 0,
      governance: 1.7,
      openness: 5,
      interoperability: 5,
      support: 5,
      sustainability: 4,
    ),
  ),
))

#let ubuntu = make-product((
  name: "Ubuntu",
  vendor: "Canonical",
  origin: "Royaume-Unis 🇬🇧",
  license: "Multiples",
  business-model: "Freemium",
  ias: (
    pillars: (
      jurisdiction: 0,
      governance: 1.3,
      openness: 4.3,
      interoperability: 1,
      support: 5,
      sustainability: 4,
    ),
  ),
))

=== Debian

Debian est une distribution Linux créée en 1993, réputée pour sa stabilité et son adhésion stricte
aux principes du logiciel libre. Elle est développée par le projet Debian, une communauté
internationale financée par des dons et constituée intégralement de bénévoles.

#product-fact-sheet(
  debian,
  details: (
    jurisdiction: [
      Le projet Debian n'est pas soumis à une juridiction précise : il s'agit d'une communauté
      distribuée internationalement. Ses seules racines juridiques sont celles des organisations à
      but non lucratif à travers lesquelles les dons sont perçus (par exemple Debian France ou
      Software in the Public Interest, Inc). Ces organisations n'ont pas d'influence sur la
      gouvernance @debian_constitution. Les infrastructures de construction et de distribution des
      paquets logiciels sont également répartis internationalement, avec une bonne partie localisée
      aux États-Unis, mais aussi en Europe, et plusieurs miroirs existent en France @debian_mirrors.
      La nature internationale du projet Debian lui donne les moyens de se prémunir contre les
      pressions légales d'un état spécifique. Debian n'envoie pas de télémétrie, il n'y a pas de
      traitement de quelconques données utilisateur.
    ],
    governance: [
      Le projet Debian est une communauté sans motivation financière gérée par des bénévoles. Le
      projet suit un modèle démocratique dans lequel les décisions sont prises collectivement par
      ses membres, et documentées publiquement @debian_constitution. N'importe qui peut devenir
      contributeur @debian_diversity. Le projet ne sert les intérêts d'aucune entreprise spécifique.
    ],
    openness: [
      Les composants de Debian sont tous placés sous des licences libres suivants les Debian Free
      Software Guidelines (DFSG) @debian_social_contract. Les sources sont auditables, modifiables,
      et redistribuables, sans restrictions. Les processus sont également transparents : les
      développements et les suivis des vulnérabilités sont publiquement accessibles.
    ],
    interoperability: [
      Le format deb utilisé pour la gestion des paquets logiciels est le format le plus vaste de
      l'écosystème Linux. Il est souvent supporté nativement par les éditeurs tiers qui fournissent
      des logiciels compatibles avec Linux. Les miroirs Debian qui servent des paquets sont
      accessibles gratuitement.
    ],
    support: [
      Debian a toujours été gratuit et a pour objectif de le demeurer @debian_social_contract. La
      documentation officielle est riche @debian_documentation, et se présente sous différentes
      formes : manuels, wiki, forum. C'est une distribution Linux mature et répandue, rendant sa
      maintenance très accessible via du personnel interne, ou avec du support tiers chez toute ESN
      compétente.
    ],
    sustainability: [
      Le projet Debian est très dynamique et possède plus de mille contributeurs actifs
      @debian_contributors. Le projet est soutenu financièrement et matériellement @debian_partners
      par de nombreuses entreprises et individus. Les paquets logiciels sont maintenus à jour. Les
      versions majeures de l'OS sont maintenues pendant trois ans, avec deux ans supplémentaires en
      LTS. Il est également possible de payer les prestations d'une entreprise tierce française,
      Freexian, qui propose une offre appelée Extended LTS allongeant la durée de vie des versions
      majeures de cinq ans supplémentaires @debian_elts. Debian a une très large compatibilité
      matérielle, permettant l'exploitation d'ordinateurs âgés, notamment via la prise en charge des
      architectures CPU 32 bits @debian_ports. Une installation avec environnement de bureau
      nécessite 2 Go de mémoire (2x moins que Windows 11), et 10 Go de stockage (6x moins que
      Windows 11) @debian_installation_guide.
    ],
  ),
  analysis: [
    Debian est le choix de la stabilité et du logiciel libre. C'est l'un des OS les plus
    indépendants politiquement et commercialement. Les infrastructures actuelles de construction des
    paquets logiciels sont partiellement localisées dans des pays hors de l'Union Européenne, mais
    n'en sont pas dépendantes pour autant. Debian a une très vaste compatibilité matérielle, lui
    permettant d'étendre la durée de vie des machines. C'est un système très généraliste, qui
    demande donc un effort initial de configuration pour lisser l'expérience utilisateur. C'est l'OS
    idéal pour un parc géré par une équipe technique compétente.
  ],
)

=== openSUSE

openSUSE est une distribution Linux communautaire parrainée par l'entreprise allemande SUSE Software
Solutions Germany GmbH. Elle possède plusieurs déclinaisons : stable, rolling release, avec ou sans
immutabilité. L'entreprise propose sa propre alternative non communautaire payante, appelée SUSE
Linux Enterprise, donnant accès à des services et support professionnels.

#product-fact-sheet(
  opensuse,
  details: (
    jurisdiction: [
      La politique du projet openSUSE impose que son président soit un employé de l'entreprise SUSE
      @opensuse_guiding_principles. Les infrastructures de construction et de distribution des
      paquets logiciels appartiennent à SUSE et sont principalement localisées en Allemagne, avec
      des miroirs à l'international, dont en France @opensuse_mirrors. L'OS n'envoie pas de
      télémétrie, il n'y a pas de traitement de quelconques données utilisateur.
    ],
    governance: [
      Bien que le projet openSUSE soit communautaire et sans but lucratif, il est très dépendant de
      SUSE, qui est une entreprise privée. Cette dépendance est présente aussi bien au niveau des
      infrastructures qu'au niveau du conseil d'administration du projet, partiellement constitué de
      membres de SUSE @opensuse_guiding_principles. L'entreprise est détenue par EQT AB
      @suse_private_equity, un fonds d'investissement suédois côté en bourse. Ces liens ont un
      impact sur le soutien financier du projet, mais n'influencent pas les décisions guidant la
      direction du projet, qui sont prises de façon communautaire et démocratique @opensuse_members,
      et sont publiquement documentées. N'importe qui peut devenir nouveau contributeur.
    ],
    openness: [
      openSUSE est sous licence GPLv2 @opensuse_license, garantissant que ses sources sont
      auditables, modifiables, et redistribuables, sans restrictions.
    ],
    interoperability: [
      Le format RPM utilisé pour la gestion des paquets logiciels est un format très répandu dans
      l'écosystème Linux, développé par Red Hat. Les miroirs openSUSE qui servent ces paquets sont
      accessibles gratuitement.
    ],
    support: [
      openSUSE a toujours été gratuit et a pour objectif de le demeurer
      @opensuse_guiding_principles. Plusieurs sources de documentation sont disponibles sous
      différentes formes : wiki, manuels, forum. L'accessibilité de ces ressources permet à
      n'importe quel technicien ou ESN d'acquérir les compétences nécessaires au maintien de cet OS.
      De plus, l'entreprise SUSE propose sa propre alternative payante avec support professionnel,
      appelée SUSE Linux Enterprise.
    ],
    sustainability: [
      Le projet openSUSE possède une grande base communautaire contribuant à son développement,
      ainsi qu'une participation continue de l'enterprise SUSE. Le projet est parrainé
      matériellement et financièrement par neuf entreprises dont SUSE @opensuse_sponsors. Les
      individus peuvent aussi faire des dons matériels. Les paquets logiciels sont maintenus à jour.
      De nouvelles versions de l'OS sortent tous les ans, et sont toutes maintenues pendant 2 ans.
      Les ressources recommandées officiellement pour une installation openSUSE avec environnement
      de bureau sont 2 Go de mémoire (2x moins que Windows 11) et 8 Go de stockage (8x moins que
      windows 11) @opensuse_hw_reqs.
    ],
  ),
  analysis: [
    openSUSE est un choix qui va dans le sens du logiciel libre et européen, accompagné d'une
    ouverture sur une alternative payante avec support professionnel. L'OS se distingue aussi par la
    présence native d'outils d'administration uniques au projet : YaST, qui offre une interface
    d'administration graphique, et Snapper, qui facilite la prise et restauration de snapshots.
  ],
)

=== Fedora

Fedora est une distribution Linux communautaire parrainée par l'entreprise américaine Red Hat. Elle
possède plusieurs déclinaisons, dont certaines immutables (les éditions Atomic Desktop). Red Hat
propose sa propre alternative commerciale basée sur Fedora, appelée Red Hat Linux Enterprise (RHEL),
donnant accès à du support professionnel étendu.

#product-fact-sheet(
  fedora,
  details: (
    jurisdiction: [
      Le projet Fedora est parrainé par l'entreprise Red Hat, elle-même détenue par IBM. Les
      infrastructures de construction des paquets logiciels sont celles de Red Hat, et sont donc
      principalement localisées aux États-Unis. Des miroirs existent dans le monde et notamment en
      France, mais cela ne change pas l'origine des paquets. Le système n'envoie aucune télémétrie
      par défaut.
    ],
    governance: [
      Le projet Fedora est communautaire, mais il est très dépendant de Red Hat, une entreprise
      privée détenue par IBM, qui est côté en bourse. Cette dépendance est très forte au niveau des
      finances et des infrastructures, et elle est partielle au niveau de la gouvernance. Le charte
      du Conseil de Fedora impose que la position de chef et quelques autres positions du conseil
      soient occupées par des employés de Red Hat @fedora_council. Néanmoins, D'autres positions du
      conseil sont tenues par des membres de la communauté, et les décisions guidant le projet sont
      prises de façon collective et transparente. Les nouveaux contributeurs sont les bienvenus
      @fedora_get_involved.
    ],
    openness: [
      Fedora est sous licence MIT @fedora_license, garantissant que ses sources soient auditables,
      modifiables, et redistribuables, sans restrictions.
    ],
    interoperability: [
      Fedora utilise le format RPM pour ses paquets logiciels. Ce format a été créé par Red Hat, et
      a une grande couverture dans l'écosystème Linux. Les miroirs distribuant ces paquets logiciels
      sont accessibles gratuitement.
    ],
    support: [
      Fedora est gratuit, et a pour objectif de le rester @fedora_mission. Des ressources et
      documentations en tout genre sont disponibles : wiki, manuels, forum. De plus, il s'agit d'une
      distribution dont l'utilisation est répandue. Ces éléments en font une distribution pour
      laquelle il n'est pas difficile de trouver du personnel ou des ESN qualifiées pour la
      maintenir. En outre, l'entreprise Red Hat propose sa propre alternative payante avec support
      professionnel, appelée Red Hat Enterprise Linux (RHEL).
    ],
    sustainability: [
      Le projet Fedora a une communauté large et active de contributeurs, soutenue par la
      participation continue de l'entreprise Red Hat. Le projet est parrainé par une dizaine
      d'entreprises, dont la plus impliquée est naturellement Red Hat @fedora_sponsors. Les paquets
      logiciels sont maintenus à jour. Une nouvelle version majeure de Fedora sort tous les 6 mois,
      et chacune d'entre elles est maintenue pendant 13 mois @fedora_release_cycle. Les ressources
      matérielles minimum recommandées pour une installation Fedora sont 2 Go de mémoire (2x moins
      que Windows 11) et 15 Go de stockage (4x moins que Windows 11) @fedora_hw_overview.
    ],
  ),
  analysis: [
    Fedora, et son alternative payante RHEL, sont des distributions réputées de qualité pour les
    entreprises. Fedora possède certains avantages intéressants par rapport à d'autres
    distributions, notamment sa prise en charge native des politiques de sécurité SELinux. Ses
    cycles de release relativement courts donnent l'avantage des logiciels plus récents, mais au
    coût d'une certaine stabilité. De façon générale, les points forts de cet OS sont à pondérer
    avec les coûts non négligeables en matière de souveraineté causés par ses racines juridiques
    américaines.
  ],
)

=== Ubuntu

Ubuntu est une distribution Linux basée sur Debian. Elle est développée par l'entreprise britannique
Canonical Ltd, avec des contributions communautaires. Canonical propose des services payants donnant
accès à du support étendu et à du conseil professionnel.

#product-fact-sheet(
  ubuntu,
  details: (
    jurisdiction: [
      Ubuntu est développé par l'entreprise britannique Canonical Group Ltd. Le Royaume-Unis est
      concerné par le "US-UK Data Access Agreement", un accord conclus en 2022 sous l'égide du
      @cloud-act américain. L'entreprise possède une filiale appelée "Canonical USA Inc." qui est
      basée aux États-Unis, ce qui renforce ses liens avec la juridiction américaine. Les
      infrastructures de construction des paquets logiciel au format deb sont celles de leur service
      appelé Launchpad, principalement localisé au Royaume-Unis. Les infrastructures du Snap Store
      dépendent quant à elles lourdement de fournisseurs cloud publics américains.
    ],
    governance: [
      Ubuntu est développé par Canonical, une entreprise privée qui n'appartient à aucune
      organisation parente, et qui est donc en pleine possession de ses finances et arbitrages. Les
      décisions faisant avancer Ubuntu sont prises collectivement au seins de différents commités
      communautaires @ubuntu_governance, et leurs échanges sont publiquement accessibles. Néanmoins,
      Canonical se réserve le droit d'arbitrage final, et a déjà imposé des décisions unilatérales
      par le passé, comme l'intégration à Ubuntu du service propriétaire Snap Store.
    ],
    openness: [
      Ubuntu est une distribution sous licence globale libre : seuls les les paquets logiciels
      assemblés par Ubuntu ont des licences devant être respectées @ubuntu_licenses.
    ],
    interoperability: [
      Ubuntu utilise deux formats de paquets logiciels : deb et snap. Le format deb est le plus
      répandu dans l'écosystème Linux. Les serveurs distribuant ces paquets sont accessibles
      librement en HTTP, et ont de nombreux miroirs. En revanche, le Snap Store est un service
      propriétaire de Canonical : son implémentation et ses API ne sont pas documentées.
    ],
    support: [
      Ubuntu est une distribution open source, documentée, et dont l'utilisation est répandue.
      Canonical propose aussi des services payant de support étendu et de conseil professionnel. En
      outre, il est possible de trouver facilement du personnel ou des ESN compétentes pour avoir du
      support tiers ou interne.
    ],
    sustainability: [
      Canonical, qui possède plus de 1 200 employés, consacre une grande part de ses efforts dans le
      développement d'Ubuntu @ubuntu_canonical. L'entreprise soutien son développement
      matériellement et financièrement. Elle génère aussi des revenus avec des services de conseil
      sur des sujets indépendants d'Ubuntu. Les individus peuvent aussi faire des dons pour soutenir
      le développement de la distribution. Les versions LTS d'Ubuntu sortent tous les 2 ans, et sont
      prises en charge pendant 5 ans. Le service payant Ubuntu Pro, commercialisé par Canonical,
      permet d'ajouter 5 ans de prise en charge supplémentaire. Les ressources minimum recommandées
      pour une installation sur une machine physique sont 4 Go de mémoire (comme Windows 11) et 25
      Go de stockage (2,5x moins que Windows 11) @ubuntu_sys_reqs.
    ],
  ),
  analysis: [
    Ubuntu constitue une alternative à Debian qui se veut plus axée sur des problématiques
    d'entreprise. Les configurations par défaut offrent une expérience moins généraliste mais plus
    lisse. Les offre payantes de Canonical donnent accès à du conseil et à du support de longue
    durée sans passer par des prestataires tiers. En contrepartie, le projet a des liens juridiques
    avec les États-Unis, sa gouvernance est moins communautaire, et l'intégration grandissante du
    Snap Store propriétaire pose des questions sur les directions futures.
  ],
)

=== Synthèse et Recommandation

*Recommandation :* La nature communautaire, libre et robuste de Debian lui confère l'indice
d'autonomie stratégique le plus élevé. C'est le choix à privilégier pour une équipe technique
compétente, capable de s'investir dans la configuration des systèmes et dans la résolution
d'éventuels incidents opérationnels. En revanche, s'il est jugé indispensable d'avoir une proximité
professionnelle avec l'éditeur du système d'exploitation, alors openSUSE est un choix pertinent.
Cette alternative allie souveraineté européenne et ouverture vers une solution professionnelle en
cas de besoin grâce à SUSE Enterprise Linux. Enfin, les deux derniers choix, Fedora et Ubuntu,
présentent des désavantages conséquents en matières de souveraineté et de gouvernance, mais
bénéficient d'un écosystème plus répandu que celui d'openSUSE. Ce dernier point peut potentiellement
augmenter la quantité de documentation communautaire en ligne, ou faciliter la recherche d'employés
internes compétents familiarisés avec ces distributions. Ubuntu est le choix le moins recommandé,
accusant d'une intégration progressive avec le Snap Store propriétaire, et d'une démarcation plus
floue entre gouvernance communautaire et gouvernance commerciale.

#products-radar-comparison(
  (debian, opensuse, fedora, ubuntu),
  title: "Comparatif des systèmes d'exploitation pour les postes utilisateurs",
)

== Brique fonctionnelle : Gestion des politiques et configurations du parc

Dans le cadre de la transition des postes de travail vers un écosystème GNU/Linux, l’abandon des
outils Microsoft (MECM/SCCM, Intune) nécessite une refonte des mécanismes de gestion du parc.

Cette brique couvre l’ensemble des mécanismes permettant d’industrialiser le cycle de vie des postes
de travail. À savoir, le déploiement initial (provisioning), la configuration continue, ainsi que le
maintien en condition opérationnelle et conformité.

La grille d’évaluation IAS détaillée est accessible ici : @grille_eval_ias_outil_conf_poste

=== Provisioning des postes (déploiement initial)

Le provisioning correspond à la phase initiale du cycle de vie du poste de travail. Il regroupe
l’ensemble des mécanismes permettant de déployer automatiquement un poste GNU/Linux, depuis un état
vierge, sans intervention manuelle.

Cette étape couvre le démarrage via le réseau (PXE / iPXE @pxe), l’installation automatisée du
système, l’application des premières configurations et l’intégration du poste dans les briques
centrales du système d’information (IAM, inventaire, configuration).

Contrairement à la configuration continue, le provisioning est une opération ponctuelle qui vise à
produire un poste conforme, reproductible et prêt à être pris en charge par les outils de gestion du
parc.

Dans une logique de souveraineté et de maîtrise de la chaîne technique, cette sous-brique s’appuie
exclusivement sur des outils libres, standards et auto-hébergés.

=== iPXE + Preseed + scripts

Une chaîne iPXE + Preseed + scripts de post-installation permet d’automatiser intégralement
l’installation du système d'exploitation : boot réseau, installation non interactive, configuration
initiale, puis intégration aux briques centrales (IAM, inventaire, durcissement).

#fact-sheet(
  "iPXE + Preseed + scripts",
  "Communautaire",
  "Libre (standards PXE/DHCP/TFTP/HTTP + outils GPL)",
  "Communautaire",
  94,
  [
    - *Données (5/5)* : Déploiement entièrement On-Premise. Aucun flux vers un cloud tiers. Contrôle
      total des images, scripts et artefacts.
    - *Gouvernance (5/5)* : Outils standards et communautaires, gouvernance ouverte et transparente.
    - *Licence (5/5)* : Chaîne basée sur des composants libres et auditable. Aucune dépendance à un
      outil propriétaire.
    - *Interopérabilité (4/5)* : Excellente compatibilité Debian-like. Intégration facilitée avec
      IAM et inventaire via scripts/CLI/API.
    - *Coût (5/5)* : Licence 0€. Coût limité à l’infrastructure (PXE/HTTP) et à l’exploitation.
    - *Pérennité (4/5)* : Socle simple, durable et sobre. Risque limité, mais dépendance à
      l’ingénierie interne pour maintenir les templates.
  ],
  "Cette chaîne constitue le socle le plus cohérent pour un provisioning souverain : légère, maîtrisable et reproductible. Elle permet d’industrialiser rapidement le déploiement tout en gardant une maîtrise totale de la chaîne technique.",
)

=== FAI (Fully Automated Install)
#v(0.6em)

FAI est un outil historique Debian permettant des installations totalement automatisées via des
classes de configuration. Très flexible, il demande en contrepartie une expertise plus élevée.

#fact-sheet(
  "FAI (Fully Automated Install)",
  "Communautaire",
  "GPLv2",
  "Communautaire",
  89,
  [
    - *Données (5/5)* : Déploiement On-Premise, contrôle total.
    - *Gouvernance (4/5)* : Projet stable, mais moins “mainstream” que d’autres outils.
    - *Licence (5/5)* : GPLv2, audit complet.
    - *Interopérabilité (4/5)* : Très adapté Debian. Intégration possible avec IAM/inventaire via
      scripts.
    - *Coût (5/5)* : Licence 0€, coût d’exploitation lié à la complexité.
    - *Pérennité (4/5)* : Durable, mais dépend fortement de la compétence interne.
  ],
  "FAI est un excellent complément pour des déploiements avancés, mais sa complexité opérationnelle le rend moins adapté comme socle initial si l’objectif prioritaire est la simplicité et la montée en charge rapide.",
)

=== Foreman + Katello

Foreman est une plateforme de provisioning et de gestion de cycle de vie (dashboard, API,
orchestration). Très complète, mais plus lourde à opérer dans un contexte de poste Debian-like.

#fact-sheet(
  "Foreman + Katello",
  "International",
  "GPLv3",
  "Communautaire. Support pro disponible.",
  86,
  [
    - *Données (5/5)* : Déploiement On-Premise possible.
    - *Gouvernance (4/5)* : Projets structurés, roadmaps actives.
    - *Licence (5/5)* : GPLv3, audit complet.
    - *Interopérabilité (4/5)* : Puissant via API, mais orientation forte “fleet/infra” et
      intégration Debian à cadrer.
    - *Coût (3/5)* : Licence 0€ mais coûts d'exploitation plus élevés (stack lourde).
    - *Pérennité (4/5)* : Projets pérennes, mais complexité et dépendances plus importantes.
  ],
  "Foreman est très pertinent pour des besoins d’orchestration et de gestion de parc à grande échelle, mais il peut être surdimensionné pour un provisioning orienté sobriété et maîtrise opérationnelle.",
)

=== FOG Project
#v(0.6em)

FOG Project est une solution libre de clonage et de déploiement de postes via le réseau. Elle
s'appuie sur PXE/iPXE pour amorcer les machines, puis orchestre l’imaging (capture/déploiement
d’images disque), avec des fonctionnalités de gestion (inventaire, tâches planifiées, multicast).

#fact-sheet(
  "FOG Project",
  "Communautaire",
  "GPL (logiciel libre)",
  "Communautaire",
  72,
  [
    - *Données (5/5)* : Déploiement entièrement On-Premise. Contrôle total des images, scripts et
      flux de provisioning.
    - *Gouvernance (4/5)* : Projet communautaire structuré, mais avec une communauté plus restreinte
      que les standards Debian.
    - *Licence (5/5)* : Logiciel libre, code auditable et modifiable.
    - *Interopérabilité (3.5/5)* : Très pertinent pour l’imaging et le déploiement via PXE/iPXE,
      mais moins intégré nativement à Debian/Preseed qu’une chaîne dédiée (nécessite cadrage des
      workflows et du post-install).
    - *Coût (5/5)* : Licence 0€. Coûts limités à l'infrastructure (stockage, réseau) et à
      l’exploitation.
    - *Pérennité (3/5)* : Solution éprouvée pour l’imaging, mais l’approche “images disque” peut
      devenir plus coûteuse à maintenir à grande échelle qu’un provisioning déclaratif (templates +
      post-install).
  ],
  "FOG est une alternative crédible lorsqu’un besoin fort d’imaging (clonage, multicast) est prioritaire. Dans un contexte Debian/Scibian orienté sobriété et maîtrise, il reste cependant moins naturel qu’une chaîne iPXE + Preseed + scripts, car il recentre la logique sur des images à maintenir plutôt que sur des templates déclaratifs.",
)

=== Synthèse et Recommandation Provisioning

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*iPXE + Preseed*], [*FAI*], [*Foreman*], [*FOG*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*], score-badge(94), score-badge(89), score-badge(86), score-badge(72),
    [*Licence*], [Libre], [GPLv2], [GPLv3], [GPL],
    [*Orientation*],
    [Léger & souverain],
    [Debian expert],
    [Plateforme complète],
    [Imaging & clonage],
  ),
  caption: [Comparatif synthétique des solutions de provisioning],
)

*Recommandation :* la chaîne *iPXE + Preseed + scripts* est retenue comme solution cible (Note
28/30). Elle maximise la maîtrise de bout en bout, reste parfaitement compatible Debian/Scibian et
limite la complexité opérationnelle. *FAI* est une alternative crédible pour des scénarios avancés.
*Foreman* est à considérer uniquement si un besoin fort de plateforme centralisée (dashboard/API)
devient prioritaire. *FOG* constitue une option pertinente lorsque l’imaging (clonage, multicast)
est prioritaire, au prix d’une maintenance accrue des images par rapport à une approche déclarative.


#radar_solutions(
  titre: "Comparatif des solutions de provisioning",
  produits: (
    (
      name: "iPXE + Preseed",
      value: (5, 5, 5, 4, 5, 4),
      color: "rgb(46, 204, 113)",
    ),
    (
      name: "FAI",
      value: (5, 4, 5, 4, 5, 4),
      color: "rgb(52, 152, 219)",
    ),
    (
      name: "Foreman",
      value: (5, 4, 5, 4, 3, 4),
      color: "rgb(241, 196, 15)",
    ),
    (
      name: "FOG",
      value: (5, 4, 5, 3.5, 5, 3),
      color: "rgb(155, 89, 182)",
    ),
  ),
)

== Configuration

Tout au long du cycle de vie du poste de travail, la configuration continue, ainsi que le maintien
en condition opérationnelle sont des besoins essentiels pour assurer la sécurité et la conformité du
poste de travail.

Dans ce contexte, l’adoption d’approches de type *Infrastructure as Code* (IaC) permet de garantir
la reproductibilité, la traçabilité et la cohérence des configurations à grande échelle.

Cette section évalue les solutions majeures du marché pour la configuration et l’orchestration du
parc (*Ansible*, *Puppet*, *OpenVox*, et *Rudder*), à l’aune de l’Indice d’Autonomie Stratégique.

=== Ansible

Ansible est une solution libre sans-agent pour l'automatisation de la configuration d'ordinateurs.

#fact-sheet(
  "Ansible (Red Hat / IBM)",
  "États-Unis 🇺🇸",
  "GPLv3 (ansible-core) / Propriétaire (Ansible Automation Platform)",
  "Support Enterprise disponible",
  73,
  [
    - *Maîtrise des données & Juridiction (3.34/5)* : Solution auto-hébergeable fonctionnant sans
      agent (réduction de la surface d'attaque). La confidentialité des données dépend de
      l'implémentation (ex: utilisation d'Ansible Vault pour les secrets) et de la sécurisation du
      nœud de contrôle.
    - *Gouvernance (1/5)* : Projet sponsorisé par Red Hat (IBM), qui détient la marque et salarie la
      majorité de la "Core Team". Bien que les décisions techniques soient ouvertes et supervisées
      par un Steering Committee élu, l'influence de l'éditeur reste prépondérante sur la roadmap
      stratégique. Risque de souveraineté lié à un éditeur américain, bien que le code soit ouvert.
    - *Licence (5/5)* : Le moteur ansible-core est entièrement libre (GPLv3). Les "Collections"
      (modules) peuvent avoir leurs propres licences (généralement permissives type BSD/Apache),
      favorisant la réutilisation.
    - *Interopérabilité (4.5/5)* : S'appuie sur des standards ouverts (YAML pour les playbooks, JSON
      pour les retours modules) et des protocoles standards (SSH, WinRM). Aucune installation
      spécifique requise sur les cibles ("Agentless"), garantissant une absence de verrouillage
      technique.
    - *Coût (4.33/5)* : Version communautaire (ansible-core + interface web AWX) gratuite. La
      version entreprise (AAP) avec support Red Hat est onéreuse (modèle de souscription par nœud
      géré).
    - *Pérennité & Sobriété (3.5/5)* : Standard du marché avec une immense communauté active. Côté
      sobriété : l'exécution en Python et le mode de connexion SSH (ouvertures de sessions
      multiples) peuvent être plus consommateurs en ressources CPU/Réseau que des agents compilés
      (type Go/Rust), mais cela évite la maintenance d'agents permanents.
  ],
  "Ansible s'impose comme le standard de facto de l'automatisation, alliant une architecture robuste sans agent (agentless) à un moteur entièrement libre (ansible-core sous GPLv3). Cependant, la prépondérance de Red Hat (IBM) dans sa gouvernance expose l'organisation à un risque de souveraineté (juridiction américaine) et à une stratégie produit à deux vitesses. L'usage de la version communautaire constitue un excellent levier d'indépendance technologique et économique, à condition d'internaliser la compétence technique pour pallier l'absence de support contractuel et assurer la maintenance de l'outillage périphérique (AWX).",
)

=== Puppet Enterprise

Puppet est une solution basée sur des agents installés sur les machines.

#fact-sheet(
  "Puppet (Perforce Software)",
  "États-Unis 🇺🇸",
  "Apache 2.0 (Puppet Open Source) / Propriétaire (Puppet Enterprise)",
  "Support Entreprise. Modèle souscription par nœud (PE).",
  47,
  [
    - *Maîtrise des données & Juridiction (2.67/5) :* Solution hébergeable On-Premise fonctionnant
      sur une architecture Client-Serveur (Agents). Bien que les données (catalogues, facts) restent
      en local, la sécurité dépend de la gestion de la PKI (certificats SSL) et du durcissement du
      Puppet Master.
    - *Gouvernance (0.34/5) :* Détenu par Perforce Software (fonds de Private Equity américains
      Clearlake et Francisco Partners). Depuis le rachat en 2022, la roadmap est devenue opaque et
      fortement orientée vers la rentabilité de l'offre commerciale, au détriment de l'animation
      communautaire. Risque élevé d'enfermement propriétaire.
    - *Licence (2.33/5) :*
      Modèle Open Core :
      - *Puppet Open Source :* Licence Apache 2.0. Moteur robuste mais livré "nu" (ligne de
        commande).
      - *Puppet Enterprise :* Licence propriétaire. Verrouille les fonctionnalités essentielles à
        l'exploitation à l'échelle (Console Web unifiée, RBAC, Orchestrator, Reporting de
        conformité). Contrairement à Ansible, il n'y a pas d'équivalent officiel "upstream" complet
        pour l'interface graphique (nécessite l'intégration complexe d'outils tiers).
    - *Interopérabilité (3/5) :* Repose sur un DSL (Domain Specific Language) propriétaire basé sur
      Ruby. Bien que puissant pour la gestion d'état, ce langage crée une barrière à l'entrée et une
      dette technique (compétences rares). L'intégration nécessite souvent des modules spécifiques
      ou des développements en Ruby.
    - *Coût (3/5) :*
      - *Enterprise :* Coûteux, tarification par nœud.
      - *Open Source :* Gratuit en licence, mais @TCO élevé. La maintenance de la stack technique
        (Java/Jetty, PuppetDB, PostgreSQL) et l'écriture du code Puppet demandent une expertise rare
        sur le marché du travail et donc coûteuse.
    - *Pérennité (2.5/5) :* Base installée dans de nombreuses grandes organisations. Cependant, la
      dynamique d'innovation est en net recul face à l'essor de l'IaC immuable (Terraform) et de
      l'approche *agentless* (Ansible). Le projet est mature mais perçu comme étant en phase de
      maintenance plutôt qu'en expansion.
  ],
  "Puppet reste une référence pour le maintien de conformité en continu (State Enforcement) sur des parcs massifs, là où son architecture basée sur des agents excelle. Toutefois, son modèle Open Core restrictif et son rachat par un fonds d'investissement (Perforce) signalent une stratégie de rente plutôt que d'innovation ouverte. L'usage de la version Open Source est viable mais complexe : elle impose une courbe d'apprentissage raide (langage DSL) et l'intégration d'outils tiers pour obtenir une visibilité graphique, rendant le ticket d'entrée technique beaucoup plus élevé que ses concurrents modernes.",
)

=== OpenVox (Vox Pupuli)

OpenVox est un @fork communautaire de Puppet, lancé officiellement fin 2024 / début 2025 par
l'organisation Vox Pupuli. Il a été créé pour assurer la survie d'une version totalement libre du
moteur de gestion de configuration, suite à l'arrêt du développement public et à la fermeture
progressive du code par l'éditeur propriétaire Perforce. Il vise une compatibilité avec l'écosystème
Puppet existant.

#fact-sheet(
  "OpenVox (Vox Pupuli)",
  "Mondial / Communautaire 🌐",
  "Apache 2.0",
  "Gratuit. Support via partenaires communautaires.",
  73,
  [
    - *Maîtrise des données & Juridiction (4/5)* : Solution strictement identique à Puppet sur le
      plan technique (Architecture Agent/Serveur). Auto-hébergeable sans aucune dépendance à un
      service Cloud ou SaaS. Aucune télémétrie commerciale forcée.
    - *Gouvernance (5/5)* : Piloté par Vox Pupuli, un collectif d'experts et de mainteneurs
      reconnus, fonctionnant sur un modèle communautaire. Contrairement au projet original désormais
      piloté par les intérêts financiers d'un fonds (Perforce), OpenVox garantit que la roadmap sert
      les intérêts des opérateurs techniques et non des actionnaires.
    - *Licence (5/5)* : Apache 2.0. Le code est libre, sans clause "Open Core" restrictive.
      L'objectif est de maintenir tout l'outillage nécessaire (y compris les paquets serveurs et
      agents) sous licence permissive, là où l'éditeur historique tend à ne plus distribuer la
      version libre de binaires prêts à l'emploi.
    - *Interopérabilité (1.75/5)* : Repose sur un DSL (Domain Specific Language) propriétaire basé
      sur Ruby. Bien que puissant pour la gestion d’état, ce langage crée une barrière à l’entrée et
      une dette technique (compétences rares). L’intégration nécessite souvent des modules
      spécifiques ou des développements en Ruby.
    - *Coût (3.67/5)* : Totalement gratuit. Le coût se reporte sur l'expertise humaine (comme pour
      toute solution libre).
    - *Pérennité (2.5/5)* : Projet jeune (créé en réaction à l'abandon de facto de la version libre
      par l'éditeur). Bien que porté par des experts historiques (les "anciens" de la communauté
      Puppet), il doit encore faire ses preuves sur la durée pour garantir le maintien des paquets
      de sécurité sur le long terme sans le financement d'une entreprise marraine majeure.
  ],
  "OpenVox incarne la résilience de la communauté DevOps face à la stratégie de la terre brûlée de Perforce. En forkant le moteur Puppet pour le placer sous la gouvernance neutre de Vox Pupuli, le projet offre une porte de sortie vitale aux organisations massivement investies dans le langage Puppet mais refusant le verrouillage commercial. C'est la solution de continuité par excellence pour pérenniser un parc Legacy sans subir de chantage à la licence.",
)

=== Rudder

Rudder est une solution française de "Continuous Configuration", conçue spécifiquement pour l'audit
et la conformité. Contrairement à Puppet et Ansible, Rudder adopte une approche différente. Plutôt
que d’apprendre un langage, il propose une interface web graphique où les serveurs peuvent être
configurés à la souris. En sélectionnant le résultat attendu (installer un package, configurer un
service…), en ajoutant les paramètres, Rudder s’occupe du reste.

#fact-sheet(
  "Rudder (Normation)",
  "France / Union Européenne 🇫🇷 🇪🇺",
  "Apache 2.0 / Propriétaire (plugins)",
  "Souscription par nœud avec support & plugins supplémentaires.",
  68,
  [
    - *Maîtrise des données & Juridiction (4.34/5)* : Rudder est une solution éditée par une PME
      française. Le déploiement est réalisé On-Premise. Rudder n'envoie pas de télémétrie, il n'y a
      pas de traitement de quelconques données utilisateur.
    - *Gouvernance (4.34/5)* : Bien que le projet soit sous licence libre, il est très dépendant de
      l'entreprise éditrice Normation. Toutefois, la prise de décision est tournée vers la
      communauté. La roadmap est publique et il existe de nombreux échanges actifs entre l'éditeur
      et la communauté.
    - *Licence (2.34/5)* : Solution Open-Core avec des plugins commerciaux sous licence
      propriétaire. Le modèle économique repose sur le support, l’expertise et les services.
    - *Interopérabilité (3.5/5)* : Rudder possède une API REST complète et documentée permettant de
      d'automatiser de nombreuses actions actionables habituellement via l'interface graphique de
      l'outil. L'agent Rudder est multiplateformes (compatible GNU/Linux et Windows).
    - *Coût (3/5)* : L'entreprise propose plusieurs versions selon les besoins de l'organisation
      (orientation sécurité, conformité réglementaire, ...), la tarification se calcule par noeud à
      l'année et donne accès à un support dédié.
    - *Pérennité (3/5)* : Le projet est développé depuis plus de 10 ans. Il est maintenu de façon
      continue par l'entreprise Normation. Cependant, la taille de la communauté est bien plus
      restreinte qu’Ansible ou Puppet.
  ],
  "Rudder se distingue comme une alternative française de référence pour la gestion de configuration et l'audit en continu (Continuous Compliance). Contrairement à ses concurrents qui séparent souvent moteur et interface, Rudder offre nativement une console Web complète dans sa version libre. Son développement piloté par l'éditeur français Normation garantit une immunité juridique face aux réglementations extraterritoriales. Si sa communauté est plus restreinte que celle d'Ansible, Rudder compense par une spécialisation forte sur la conformité et une architecture technique légère (l'agent est écrit en C), en faisant un choix stratégique pour les Secteurs Régulés.",
)

=== Synthèse et Recommandation

L'analyse des différentes solutions de configuration du poste de travail met en évidence des
solutions correspondant à des besoins différents.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Ansible*], [*Puppet*], [*OpenVox*], [*Rudder*]),
    table.hline(stroke: 0.5pt + black),
    [*Score global*],
    score-badge(73),
    score-badge(47),
    score-badge(73),
    score-badge(68),
    [*Juridiction*], [🇺🇸 US], [🇺🇸 US], [International 🌐], [🇪🇺 EU],
    [*Approche*],
    [Push & Pull (SSH)],
    [Pull (Agent)],
    [Pull (Agent)],
    [Pull (Agent)],
  ),
  caption: [Comparatif synthétique des scores IASSN],
)

*Recommandation :*
L'analyse croisée des solutions d’orchestration révèle l’absence de leader hégémonique sur
l'ensemble des piliers de l'Indice d’Autonomie Stratégique. Le choix final de la brique dépendra
donc d’un arbitrage entre maturité technologique et impératifs de souveraineté. Ansible s’impose
comme le choix de la standardisation opérationnelle. Son architecture sans agent et l'omniprésence
de ses compétences sur le marché facilitent une intégration rapide et garantissent une excellente
interopérabilité. Toutefois, sa gouvernance centralisée aux États-Unis impose une acceptation du
risque lié aux législations extraterritoriales. À l’inverse, Rudder se distingue par son adéquation
aux enjeux de Maintien en Condition de Sécurité (MCS). En tant que solution française, elle offre
les meilleures garanties en matière de souveraineté juridique. Son interface graphique constitue un
levier d'adoption pertinent pour les équipes moins familières avec l'approche "Infrastructure as
Code", bien que son modèle de tarification par nœud doive être mis en perspective avec les volumes
du parc à gérer. Enfin, pour les infrastructures privilégiant une autonomie totale vis-à-vis des
éditeurs commerciaux, OpenVox représente une alternative résiliente. En tant que fork libre, il
permet de pérenniser les environnements basés sur Puppet tout en s'affranchissant des risques de
fermeture de l'écosystème.

#radar_solutions(
  titre: "Comparatif des solutions de configuration des postes",
  produits: (
    (name: "Ansible", value: (3.33, 1, 5, 4.5, 4.3, 3.5), color: "#2ecc71"),
    (name: "Puppet", value: (2.67, 0.33, 2.33, 3, 3, 2.5), color: "#ff0000"),
    (name: "Rudder", value: (4.33, 4.33, 2.33, 3, 3.5, 3), color: "#3498db"),
    (name: "OpenVox", value: (4, 5, 5, 3, 1.75, 2.5), color: "#d946ef"),
  ),
)
