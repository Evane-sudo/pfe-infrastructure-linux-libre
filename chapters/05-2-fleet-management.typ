// ltex: language=fr
#import "../conf.typ": *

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
- certains paquets logiciels peuvent être nativement installés, parfois avec des customisations
  importantes ;
- les configurations par défaut sont souvent très différentes ;
- les garanties données en termes de stabilité des mises à jour et d'interopérabilité des paquets
  sont variables.

Concernant ce dernier point, nous avons choisi d'écarter les distributions suivant un modèle de mise
à jour continue par rolling release, notamment toutes celles basées sur Archlinux. Le risque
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

Pour des raisons de souveraineté, nous avons aussi choisi de ne pas évaluer les distributions basées
sur Fedora. En effet, bien que le Projet Fedora soit communautaire, sa direction technique est
susceptible de servir les intérêts de la distribution RHEL, commercialisée par l'entreprise
américaine Red Hat, elle-même détenue par IBM. Et surtout, toute l'infrastructure qui soutient la
chaîne d'approvisionnement des paquets logiciels de Fedora est dépendante de Red Hat, ce qui a un
coût non négligeable en termes de souveraineté.

=== Debian

Debian est une distribution Linux créée en 1993, réputée pour sa stabilité et son adhésion stricte
aux principes du logiciel libre. Elle est développée par le projet Debian, une communauté
internationale financée par des dons et constituée intégralement de bénévoles.

#fact-sheet(
  "Debian",
  "Internationale 🌍",
  "Multiples, suivant toutes les DFSG (Debian Free Software Guidelines)",
  "Dons, mécénat, bénévolat",
  93.3,
  [
    - *Maîtrise des données & Juridiction (3/5) :* Le projet Debian n'est pas soumis à une
      juridiction précise : il s'agit d'une communauté distribuée internationalement. Ses seules
      racines juridiques sont celles des organisations à but non lucratif à travers lesquelles les
      dons sont perçus (par exemple Debian France ou Software in the Public Interest, Inc). Ces
      organisations n'ont pas d'influence sur la gouvernance @debian_constitution. Les
      infrastructures de construction et de distribution des paquets logiciels sont également
      répartis internationalement, avec une bonne partie localisée aux États-Unis, mais aussi en
      Europe, et plusieurs miroirs existent en France @debian_mirrors. La nature internationale du
      projet Debian lui donne les moyens de se prémunir contre les pressions légales d'un état
      spécifique. Debian n'envoie pas de télémétrie, il n'y a pas de traitement de quelconques
      données utilisateur.
    - *Gouvernance (5/5) :* Le projet Debian est une communauté sans motivation financière gérée par
      des bénévoles. Le projet suit un modèle démocratique dans lequel les décisions sont prises
      collectivement par ses membres, et documentées publiquement @debian_constitution. N'importe
      qui peut devenir contributeur @debian_diversity. Le projet ne sert les intérêts d'aucune
      entreprise.
    - *Licence (5/5) :* Les composants de Debian sont tous placés sous des licences libres suivants
      les Debian Free Software Guidelines (DFSG) @debian_social_contract. Les sources sont
      auditables, modifiables, et redistribuables, sans restrictions. Les processus sont également
      transparents : les développements et les suivis des vulnérabilités sont publiquement
      accessibles.
    - *Interopérabilité (5/5) :* Le format deb utilisé pour la gestion des paquets logiciels est le
      format le plus vaste de l'écosystème Linux. Il est souvent supporté nativement par les
      éditeurs tiers qui fournissent des logiciels compatibles avec Linux. Les miroirs Debian qui
      servent des paquets sont accessibles gratuitement.
    - *Coût (5/5) :* Debian a toujours été gratuit et a pour objectif de le demeurer
      @debian_social_contract. La documentation officielle est riche @debian_documentation, et se
      présente sous différentes formes : manuels, wiki, forum. C'est une distribution Linux mature
      et répandue, rendant sa maintenance très accessible via du personnel interne, ou avec du
      support tiers chez toute ESN compétente.
    - *Pérennité (5/5) :* Le projet Debian est très dynamique et possède plus de mille contributeurs
      actifs @debian_contributors. Le projet est soutenu financièrement et matériellement
      @debian_partners par de nombreuses entreprises et individus. Les paquets logiciels sont
      maintenus à jour. Les versions majeurs de l'OS sont maintenues pendant trois ans, avec deux
      ans supplémentaires en LTS. Debian a une très large compatibilité matérielle, permettant
      l'exploitation d'ordinateurs âgés, notamment via la prise en charge des architectures CPU 32
      bits @debian_ports. Une installation avec environnement de bureau nécessite 2 Go de mémoire
      (2x moins que Windows 11), et 10 Go de stockage (6x moins que Windows 11)
      @debian_installation_guide.
  ],
  "Debian est le choix de la stabilité et du logiciel libre. C'est l'un des OS les plus indépendants politiquement et commercialement. Les infrastructures actuelles de construction des paquets logiciels sont partiellement localisées dans des pays hors de l'Union Européenne, mais n'en sont pas dépendantes pour autant. Debian a une très vaste compatibilité matérielle, lui permettant d'étendre la durée de vie des machines. C'est un système très généraliste, qui demande donc un effort initial de configuration pour lisser l'expérience utilisateur. C'est l'OS idéal pour un parc géré par une équipe technique compétente.",
)

=== openSUSE

openSUSE est une distribution Linux communautaire parrainée par l'entreprise allemande SUSE Software
Solutions Germany GmbH. Elle possède plusieurs déclinaisons : stable, rolling release, avec ou sans
immutabilité. L'entreprise propose sa propre alternative non communautaire payante, appelée SUSE
Linux Enterprise, donnant accès à des services et support professionnels.

#fact-sheet(
  "openSUSE",
  "Allemagne 🇩🇪 / Suède 🇸🇪",
  "GPLv2",
  "Dons et parrainage",
  85,
  [
    - *Maîtrise des données & Juridiction (3/5) :* La politique du projet openSUSE impose que son
      président soit un employé de l'entreprise SUSE @opensuse_guiding_principles. Les
      infrastructures de construction et de distribution des paquets logiciels appartiennent à SUSE
      et sont principalement localisées en Allemagne, avec des miroirs à l'international, dont en
      France @opensuse_mirrors. L'OS n'envoie pas de télémétrie, il n'y a pas de traitement de
      quelconques données utilisateur.
    - *Gouvernance (3/5) :* Bien que le projet openSUSE soit communautaire et sans but lucratif, il
      est très dépendant de SUSE, qui est une entreprise privée. Cette dépendance est présente aussi
      bien au niveau des infrastructures qu'au niveau du conseil d'administration du projet,
      partiellement constitué de membres de SUSE @opensuse_guiding_principles. L'entreprise est
      détenue par EQT AB @suse_private_equity, un fonds d'investissement suédois. Malgré ces liens,
      les décisions guidant la direction du projet sont prises de façon communautaire et
      démocratique @opensuse_members, et sont publiquement documentées. N'importe qui peut devenir
      nouveau contributeur.
    - *Licence (5/5) :* openSUSE est sous licence GPLv2 @opensuse_license, garantissant que ses
      sources sont auditables, modifiables, et redistribuables, sans restrictions.
    - *Interopérabilité (5/5) :* Le format RPM utilisé pour la gestion des paquets logiciels est un
      format très répandu dans l'écosystème Linux, développé par Red Hat. Les miroirs openSUSE qui
      servent ces paquets sont accessibles gratuitement.
    - *Coût (5/5) :* openSUSE a toujours été gratuit et a pour objectif de le demeurer
      @opensuse_guiding_principles. Plusieurs sources de documentation sont disponibles sous
      différentes formes : wiki, manuels, forum. L'accessibilité de ces ressources permet à
      n'importe quel technicien ou ESN d'acquérir les compétences nécessaires au maintien de cet OS.
      De plus, l'entreprise SUSE propose sa propre alternative payante avec support professionnel,
      appelée SUSE Linux Enterprise.
    - *Pérennité (4.5/5) :* Le projet openSUSE possède une grande base communautaire contribuant à
      son développement, ainsi qu'une participation continue de l'enterprise SUSE. Le projet est
      parrainé matériellement et financièrement par neuf entreprises dont SUSE @opensuse_sponsors.
      Les individus peuvent aussi faire des dons matériels. Les paquets logiciels sont maintenus à
      jour. De nouvelles versions de l'OS sortent tous les ans, et sont toutes maintenues pendant 2
      ans. Les ressources recommandées officiellement pour une installation openSUSE avec
      environnement de bureau sont 2 Go de mémoire (2x moins que Windows 11) et 8 Go de stockage (8x
      moins que windows 11) @opensuse_hw_reqs.
  ],
  "openSUSE est un choix qui va dans le sens du logiciel libre et européen, accompagné d'une ouverture sur une alternative payante avec support professionnel. L'OS se distingue aussi par la présence native d'outils d'administration uniques au projet : YaST, qui offre une interface d'administration graphique, et Snapper, qui facilite la prise et restauration de snapshots.",
)

=== Synthèse et Recommandation

#radar_solutions(
  titre: "Comparatif des systèmes d'exploitation pour les postes utilisateurs",
  produits: (
    (name: "Debian", value: (3, 5, 5, 5, 5, 5), color: "#2ecc71"),
    (name: "OpenSUSE", value: (3, 3, 5, 5, 5, 4.5), color: "#ff0000"),
  ),
)

== Brique fonctionnelle : Gestion des politiques et configurations du parc

Dans le cadre de la transition des postes de travail vers un écosystème GNU/Linux, l’abandon des
outils Microsoft (MECM/SCCM, Intune) nécessite une refonte des mécanismes de gestion du parc.

Cette brique couvre l’ensemble des mécanismes permettant d’industrialiser le cycle de vie des postes
de travail. À savoir, le déploiement initial (provisioning), la configuration continue, ainsi que le
maintien en condition opérationnelle et conformité.

La grille d’évaluation IAS détaillée est accessible ici : @grille_eval_ias_outil_conf_poste

=== Provisioning des postes (déploiement initial)

Le provisioning correspond à la phase initiale du cycle de vie du poste de travail.
Il regroupe l’ensemble des mécanismes permettant de déployer automatiquement un poste GNU/Linux,
depuis un état vierge, sans intervention manuelle.

Cette étape couvre le démarrage via le réseau (PXE / iPXE @pxe), l’installation automatisée du
système (Debian / Scibian), l’application des premières configurations et l’intégration du poste
dans les briques centrales du système d’information (IAM, inventaire, configuration).

Contrairement à la configuration continue, le provisioning est une opération ponctuelle
qui vise à produire un poste conforme, reproductible et prêt à être pris en charge
par les outils de gestion du parc.

Dans une logique de souveraineté et de maîtrise de la chaîne technique, cette sous-brique
s’appuie exclusivement sur des outils libres, standards et auto-hébergés.


=== iPXE + Preseed + scripts

Une chaîne iPXE + Preseed + scripts de post-installation permet d’automatiser intégralement
l’installation Debian/Scibian : boot réseau, installation non interactive, configuration initiale,
puis intégration aux briques centrales (IAM, inventaire, durcissement).

#fact-sheet(
  "iPXE + Preseed + scripts",
  "Communautaire",
  "Libre (standards PXE/DHCP/TFTP/HTTP + outils GPL)",
  "Communautaire",
  4.7,
  [
    - *Données (5/5)* : Déploiement entièrement On-Premise. Aucun flux vers un cloud tiers. Contrôle total des images, scripts et artefacts.
    - *Gouvernance (5/5)* : Outils standards et communautaires, gouvernance ouverte et transparente.
    - *Licence (5/5)* : Chaîne basée sur des composants libres et auditable. Aucune dépendance à un outil propriétaire.
    - *Interopérabilité (4/5)* : Excellente compatibilité Debian-like. Intégration facilitée avec IAM et inventaire via scripts/CLI/API.
    - *Coût (5/5)* : Licence 0€. Coût limité à l’infrastructure (PXE/HTTP) et à l’exploitation.
    - *Pérennité (4/5)* : Socle simple, durable et sobre. Risque limité, mais dépendance à l’ingénierie interne pour maintenir les templates.
  ],
  "Cette chaîne constitue le socle le plus cohérent pour un provisioning souverain Debian/Scibian : légère, maîtrisable et reproductible. Elle permet d’industrialiser rapidement le déploiement tout en gardant une maîtrise totale de la chaîne technique.",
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
  4.0,
  [
    - *Données (5/5)* : Déploiement On-Premise, contrôle total.
    - *Gouvernance (4/5)* : Projet stable, mais moins “mainstream” que d’autres outils.
    - *Licence (5/5)* : GPLv2, audit complet.
    - *Interopérabilité (4/5)* : Très adapté Debian. Intégration possible avec IAM/inventaire via scripts.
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
  3.9,
  [
    - *Données (5/5)* : Déploiement On-Premise possible.
    - *Gouvernance (4/5)* : Projets structurés, roadmaps actives.
    - *Licence (5/5)* : GPLv3, audit complet.
    - *Interopérabilité (4/5)* : Puissant via API, mais orientation forte “fleet/infra” et intégration Debian à cadrer.
    - *Coût (3/5)* : Licence 0€ mais OPEX plus élevé (stack lourde).
    - *Pérennité (4/5)* : Projets pérennes, mais complexité et dépendances plus importantes.
  ],
  "Foreman est très pertinent pour des besoins d’orchestration et de gestion de parc à grande échelle, mais il peut être surdimensionné pour un provisioning Debian/Scibian orienté sobriété et maîtrise opérationnelle.",
)

=== Synthèse et Recommandation Provisioning

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*iPXE + Preseed*], [*FAI*], [*Foreman*]),
    table.hline(stroke: 0.5pt + black),
    [*Score IASSN*], score-badge(4.7), score-badge(4.0), score-badge(3.9),
    [*Licence*], [Libre], [GPLv2], [GPLv3],
    [*Orientation*],
    [Léger & souverain],
    [Debian expert],
    [Plateforme complète],
  ),
  caption: [Comparatif synthétique des solutions de provisioning],
)

*Recommandation :* la chaîne *iPXE + Preseed + scripts* est retenue comme solution cible (Note
28/30).
Elle maximise la maîtrise de bout en bout, reste parfaitement compatible Debian/Scibian et limite la
complexité opérationnelle.
*FAI* est une alternative crédible pour des scénarios avancés. *Foreman* est à considérer uniquement
si un besoin fort de plateforme centralisée (dashboard/API) devient prioritaire.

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
  71,
  [
    - *Données (2.67/5)* : Auto-hébergeable. La sécurisation des données dépend de l'implémentation et des politiques de l'entreprise.
    - *Gouvernance (1/5)* : Projet piloté par Red Hat (IBM). Décisions stratégiques centralisées. Risque lié à un éditeur américain coté en bourse.
    - *Licence (5/5)* : ansible-core est entièrement libre (GPLv3).
    - *Interopérabilité (4.5/5)* : Basé sur YAML et Python. Standard ouvert, formats stables, absence de verrouillage technique.
    - *Coût (4.33/5)* : ansible-core + AWX gratuits. Le support Red Hat pour AAP est onéreux (subscription par nœud).
    - *Pérennité & Sobriété (3.5/5)* : Immense communauté, quasi-standard du marché.
  ],
  "Ansible est technologiquement robuste, largement adopté et entièrement libre dans son cœur (ansible-core). Toutefois, la dépendance à un éditeur américain (IBM) et l’existence d’une offre Enterprise propriétaire (Automation Platform) introduisent un risque stratégique ou juridique. L’usage de la version communautaire supprime le risque économique mais réduit le niveau de support contractuel.",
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
    - *Maîtrise des données & Juridiction (2.67/5) :* Entièrement auto-hébergeable.
    - *Gouvernance (0.34/5) :* Perforce (fonds privé US). Roadmap peu transparente depuis le rachat. Orientation produit dictée par le private equity.
    - *Licence (2.33/5) :* Open Core :
      - *Puppet Open Source* = Apache 2.0, totalement libre.
      - *Puppet Enterprise* = fonctionnalités propriétaires (RBAC avancé, orchestrations, console graphique, Compliance, Node Graph, API étendues).
    - *Interopérabilité (3/5) :* Langage spécifique (Puppet Language). Standard ouvert, mais compétences rares et migrations complexes (lock-in de compétence).
    - *Coût (3/5) :* Offre Enterprise coûteuse, modèle par nœud parfois difficile à anticiper. Version open source gratuite mais sans support officiel.
    - *Pérennité (2.5/5) :* Base installée large, projet mature. Cependant ralentissement de l’innovation et perte de parts de marché face à Ansible.
  ],
  "Puppet reste une solution de configuration déclarative très robuste, adaptée aux environnements critiques. Cependant, le score de l'indice est affaibli par une gouvernance private equity opaque, une dépendance technologique forte à son langage de programmation, et un modèle Open Core qui limite certaines fonctionnalités aux offres propriétaires.",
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
  "Souscription par noeud avec support & plugins supplémentaires.",
  66,
  [
    - *Maîtrise des données & Juridiction (4.34/5)* : Rudder est une solution éditée par une PME
      française. Le déploiement est réalisé On-Premise. Rudder n'envoie pas de télémétrie, il n'y a pas
      de traitement de quelconques données utilisateur.
    - *Gouvernance (3.67/5)* : Bien que le projet soit sous licence libre, il est très dépendant de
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
  "Rudder est un candidat intéressant, notamment pour des équipes ops traditionnelles qui préfèrent une interface graphique au code. Pour une organisation qui doit qui prouver sa conformité lors d’audits (ISO 27001, PCI-DSS…).",
)

=== Synthèse et Recommandation

L'analyse des différentes solutions de configuration du poste de travail met en évidence des
solutions correspondant à des besoins différents.

#figure(
  table(
    columns: (auto, 1fr, 1fr, 1fr),
    inset: 10pt,
    stroke: none,
    table.header([], [*Ansible*], [*Puppet*], [*Rudder*]),
    table.hline(stroke: 0.5pt + black),
    [*Score global*], score-badge(71), score-badge(47), score-badge(66),
    [*Juridiction*], [🇺🇸 US], [🇺🇸 US], [🇪🇺 EU],
    [*Approche*], [Push & Pull (SSH)], [Pull (Agent)], [Pull (Agent)],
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
    (name: "Ansible", value: (2.67, 1, 5, 4.5, 4.3, 3.5), color: "#2ecc71"),
    (name: "Puppet", value: (2.67, 0.33, 2.33, 3, 3, 2.5), color: "#ff0000"),
    (name: "Rudder", value: (4.33, 3.67, 2.33, 3, 3.5, 3), color: "#3498db"),
    (name: "OpenVox", value: (3.67, 4.33, 5, 3, 3.67, 2.5), color: "#d946ef"),
  ),
)
