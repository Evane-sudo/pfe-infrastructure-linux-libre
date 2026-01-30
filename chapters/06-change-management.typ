#import "../macros.typ": *

= Approche théorique d'un projet de migration

Ce chapitre propose une synthèse analytique des retours d’expérience relatifs à la migration vers un
poste de travail GNU/Linux. Il s'appuie sur la réalisation d'entretiens et l'étude de retours
d'expérience d'acteurs ayant réalisé une migration d'un parc informatique Windows vers GNU/Linux ou
opérant un parc GNU/Linux. Nous allons nous concentrer ici sur l'analyse des méthodes appliquées au
sein d'organisations d'envergure, notamment la Gendarmerie nationale
@libre_a_vous_gendarmerie_nationale, diverses collectivités territoriales françaises, telles que les
villes de Fontaine, d'Échirolles @passer_au_libre_c_est_changer_de_monde, de Saint-Martin d'Uriage
@saint_martin_duriage_livre, différentes administrations européennes (Danemark, Allemagne, ...)
@schleswig_opensource_strategy, ainsi que la gestion du parc informatique GNU/Linux chez EDF
@scibian_debconf. Au-delà de l'identification de facteurs clés de succès, cette analyse s'attache
spécifiquement à isoler les déterminants structurels et humains qui permettent de prémunir le projet
contre l'échec.

@etude_marche_support_interministeriel_poste_linux
@etude_marche_support_interministeriel_poste_linux_retour_exp
@etude_marche_support_interministeriel_poste_linux_cdc
@etude_cas_osor_munich
@etude_cas_osor_gendarmerie

== Opportunités et modèles économiques

L'analyse économique d'une migration vers des solutions libres ne saurait se limiter à la simple
soustraction des coûts de licences propriétaires. Si la réduction des dépenses de fonctionnement est
une réalité constatée dans la quasi-totalité des organisations ayant franchi le pas, elle doit être
appréhendée à travers le prisme du Coût Total de Possession (@TCO). L'économie réalisée n'est pas
une fin en soi, mais le résultat d'une réallocation stratégique des ressources : le budget quitte la
rente logicielle pour investir dans le capital humain et la pérennité du système d'information.

=== De la dépense de licence à l'investissement humain

Les retours d'expérience, notamment celui de la Gendarmerie nationale, font état d'une baisse
significative du @TCO, estimée à environ 40 % sur la durée. Cette économie structurelle repose sur
deux leviers principaux. Le premier : la suppression des coûts de licences (système d'exploitation,
antivirus, suite bureautique) génère une marge de manœuvre budgétaire immédiate. Le second est lié à
la sobriété numérique : la moindre exigence matérielle des distributions GNU/Linux permet d'allonger
la durée de vie des postes de travail, réduisant ainsi la fréquence de renouvellement du parc et
l'empreinte carbone associée.

Cependant, cette "gratuité" du code ne signifie pas l'absence de coûts. La migration implique un
transfert de charges vers l'investissement intellectuel. Les économies réalisées sur les licences
doivent être réinjectées, au moins partiellement, dans l'expertise technique. L'administration d'un
parc Linux, bien que souvent plus stable et automatisable, requiert des compétences pointues qui
peuvent être plus onéreuses sur le marché du travail que celles liées aux environnements Microsoft
standardisés. Le modèle économique bascule donc d'une logique de consommation de produits (@opex)
vers une logique de construction de compétences et de maîtrise interne (@capex).

=== Le piège de la réduction des coûts comme objectif unique

Il est primordial de souligner qu'une migration dont le moteur principal serait la réduction
budgétaire s'expose à un risque élevé d'échec. Si l'économie est un "effet de bord" bénéfique de
l'opération, elle ne doit pas en constituer la genèse.

Une approche purement comptable tend à sous-estimer les coûts cachés de la conduite du changement
(formation, accompagnement, baisse temporaire de productivité) et à négliger l'investissement
nécessaire dans l'écosystème. Les organisations qui réussissent leur transition sont celles qui
visent avant tout la souveraineté, la sécurité et l'adaptabilité de leur système d'information.
L'argument économique sert alors à justifier la viabilité du projet auprès des décideurs financiers,
mais ne dicte pas la stratégie opérationnelle.

=== Financement et pérennité de l'écosystème libre

L'adoption de logiciels libres par des organisations d'envergure pose inévitablement la question de
la pérennité de ces solutions. Contrairement au modèle propriétaire où le financement est garanti
par la rente, via la vente de licences, le modèle libre repose sur une économie de la contribution
et du commun. Pour garantir la qualité et la sécurité des outils qu'elle utilise, l'organisation
doit passer du statut de consommateur à celui de contributeur.

Ce financement de l'écosystème peut prendre plusieurs formes, qui doivent être intégrées au budget
de la DSI :

1. La contribution : Détacher du temps de travail des développeur⸱euse⸱s et administrateur⸱ice⸱s
  internes pour contribuer au code source, à la documentation ou au rapport de bugs des projets
  amonts utilisés au sein du SI.

2. Le financement : Souscrire à des contrats de support auprès de sociétés de services spécialisées
  ou à des éditeurs de logiciels libres. Même si le support n'est pas systématiquement sollicité, ce
  financement agit comme une assurance et permet à ces entreprises de rémunérer les
  développeur⸱euse⸱s qui maintiennent le code.

3. Le mécénat et les dons : Soutenir financièrement les fondations ou les associations qui portent
  les projets critiques de l'infrastructure.

En adoptant cette posture, l'organisation ne se contente pas de réaliser des économies ; elle
investit dans la résilience de sa propre chaîne d'approvisionnement logiciel et participe à la
consolidation d'un patrimoine numérique commun.

== Cadrage stratégique et alignement de la gouvernance

La migration vers un poste de travail GNU/Linux, ne peut être réduite à une substitution
technologique ; elle constitue une transformation culturelle majeure qui exige un alignement strict
entre la vision politique de l’organisation et sa mise en œuvre opérationnelle. Les nombreux retours
d’expérience, démontrent quasi unanimement que le succès de l’opération repose avant tout sur un
portage et un sponsor fort de la part de la Direction des Systèmes d'Informations (DSI) et de la
Direction Générale de l'organisation. Cette implication au plus haut niveau est indispensable pour
légitimer la démarche de maîtrise des dépendances technologiques visée par l’organisation et
éventuellement neutraliser les pressions externes des éditeurs de logiciels propriétaires
@limux_ingerence_hp_microsoft.

== Utilisation d'un socle applicatif commun

Si la migration vers un système d'exploitation GNU/Linux constitue l'objectif final de l'autonomie
technique, la véritable bataille se joue au niveau de la couche applicative. L'analyse des
différents projets de migration vers GNU/Linux montre qu'il est impératif de dissocier la
trajectoire des usages de celle du système, en priorisant la mise en œuvre d'un socle logiciel
commun et agnostique sur l'environnement Windows existant. Cette stratégie de découplage ne doit pas
être considérée comme une phase préparatoire, mais comme le pivot central de la réduction des
risques du projet.

L'unanimité des retours d'expérience démontrent que l'adhérence des utilisateur⸱rice⸱s réside
majoritairement dans leurs outils quotidiens - navigateur web, suite bureautique, client de
messagerie - plutôt que dans le système d'exploitation lui-même. En généralisant proactivement des
solutions libres, respectant des formats interopérables et multiplateformes telles que Firefox,
LibreOffice, Thunderbird sur le parc Windows, l'organisation neutralise la dépendance fonctionnelle
à Windows bien en amont de la migration technique vers GNU/Linux. Cette approche permet de lisser la
courbe d'apprentissage sur plusieurs années et de traiter les problématiques d'interopérabilité
(formats de fichiers, macros, polices) sans les cumuler avec les ruptures liées à l'environnement de
bureau.

Dès lors, la bascule ultérieure vers GNU/Linux change de nature : elle cesse d'être une rupture
d'usage pour devenir une opération quasi transparente pour un⸱e utilisateur⸱rice retrouvant
instantanément ses logiciels de travail habituel. La priorité de la DSI doit donc porter sur la
standardisation de ce socle applicatif, qui constitue à lui seul le garant de la réversibilité et de
l'autonomie stratégique, le système d'exploitation n'étant in fine que le vecteur d'exécution de ces
outils.

== Gestion de projet

En matière de gouvernance de projet, l'analyse des précédents historiques commande de s'affranchir
des indicateurs de performance purement quantitatifs et des calendriers rigides. L'expérience
démontre qu'imposer des objectifs chiffrés, tels que des volumes de postes à migrer à date fixe ou
des seuils d'économies à court terme, constitue un facteur de risque élevé d'échec du projet. Cette
approche dirigiste, souvent déconnectée de la réalité opérationnelle, a été identifiée comme le
dénominateur commun de plusieurs échecs de migration ou de surcoûts importants, comme observé dans
le cas de la ville de Munich où les pressions temporelles ont conduit à des dérapages budgétaires
puis à un retour en arrière vers Windows @magit_limux.

La stratégie éprouvée privilégie une cinétique de déploiement sur le temps long. Ce changement de
paradigme permet de synchroniser le rythme d'industrialisation avec la maturité numérique des
agent⸱e⸱s, plutôt que de tenter de forcer l'adoption sous la contrainte d'un planning arbitraire. En
laissant le système GNU/Linux devenir la norme par un phénomène de diffusion sociale et de preuve
par l'usage au sein des équipes, l'organisation s'assure une transition pérenne où le nouveau
standard s'impose de lui-même par sa pertinence opérationnelle et non par la coercition.

@magit_migration_windows_linux

== Gestion du capital humain et traitement des résistances

L’analyse des différents retours révèle que la résistance au changement la plus critique ne provient
pas nécessairement des utilisateur⸱rice⸱s finaux, mais paradoxalement des équipes techniques. Le
passage à un environnement à base de logiciels libres peut être perçu par les administrateur⸱ice⸱s
système comme une obsolescence de leurs compétences acquises sur les écosystèmes propriétaires,
générant un sentiment de mise en danger professionnelle. La conduite du changement doit donc
intégrer un volet "Ressources Humaines" prioritaire, visant à valoriser la montée en compétence sur
les technologies libres et à adapter les profils de recrutement pour soutenir cette nouvelle
trajectoire technologique.

L’acceptation du changement par les utilisateur⸱rice⸱s finaux ne se décrète pas ; elle se construit
par une stratégie de marketing interne visant à rendre le nouvel environnement désirable plutôt que
subi. Les retours d’expérience confirment que l’un des leviers d’adhésion les plus efficaces
consiste à synchroniser la migration logicielle avec un renouvellement matériel. Cette association
psychologique positive permet de présenter le passage à Linux comme une montée en gamme de
l’environnement de travail global, et non comme une régression ou une contrainte technique.

Au-delà de l’aspect matériel, l’adhésion se renforce par la démonstration des gains fonctionnels
intrinsèques au nouveau système, qui se traduisent par une amélioration directe de la qualité de vie
numérique de l’agent⸱e. La communication doit mettre en exergue des avantages concrets tels que la
vélocité supérieure de l’indexation et de la recherche de fichiers au sein de l’explorateur de
fichier, ou encore la gestion transparente des mises à jour système qui, contrairement aux
environnements Windows, s'exécutent rapidement et ne requièrent que très ponctuellement un
redémarrage.

De plus, cette approche pragmatique gagne à être complétée par une dimension porteuse de sens,
mobilisant des arguments de responsabilité sociétale et stratégique. La sensibilisation aux enjeux
de souveraineté numérique, à la rationalisation des deniers publics (économies de licences) et à
l’impact écologique (allongement de la durée de vie du matériel grâce à la légèreté du système)
permet d'inscrire l'effort individuel d'adaptation dans un projet collectif valorisant. Toutefois,
il est impératif que ces arguments de valeurs ne supplantent jamais la finalité première : la
capacité du poste de travail à servir le métier. La migration ne peut être considérée comme un
succès que si elle garantit, in fine, le maintien ou l'amélioration de la capacité opérationnelle
des services.

== Trajectoire de migration

La méthodologie de déploiement préconisée, issue de l'analyse des pratiques éprouvées par la
Gendarmerie nationale et les collectivités de Fontaine et d’Échirolles, s’articule autour d’une
progression séquentielle. Cette approche temporelle, qui s'étend sur plusieurs années, est conçue
pour atténuer les risques opérationnels et diluer la résistance au changement. Elle se décompose en
cinq phases distinctes, allant de l'harmonisation applicative à la généralisation par défaut.

=== Sanctuarisation du socle applicatif commun et indépendance des formats

Comme expliqué précédemment, avant toute trajectoire de migration vers un poste de travail
GNU/Linux, une étape préliminaire indispensable consiste à harmoniser le socle logiciel applicatif
sur les postes Windows existants en déployant des solutions libres cibles (Firefox, LibreOffice,
Thunderbird, ...), rendant la bascule définitive du système d'exploitation quasiment transparente,
permettant de réduire le choc cognitif.

Cette première étape vise à découpler l'environnement de travail de l'utilisateur⸱rice de la couche
système sous-jacente. Il s'agit de permettre à l'organisation de recouvrer la maîtrise de ses
données en s'affranchissant des formats de documents propriétaires. En basculant vers des standards
ouverts, l'organisation neutralise les adhérences techniques (macros, polices, mises en page) qui
constituent habituellement les points de blocage majeurs lors d'une migration d'OS. Cette étape rend
la transition future quasiment transparente pour l'agent⸱e, dont les outils quotidiens demeurent
inchangés quel que soit l'environnement d'exécution.

=== Validation par la preuve

S'ensuit la phase initiale de déploiement effectif de poste de travail GNU/Linux, en se concentrant
sur un périmètre restreint. L'objectif est de cibler prioritairement les populations disposant d'une
forte appétence technique et d'un rôle décisionnel, comme le management. Cette phase cherche à
valider techniquement l'intégration de la distribution GNU/Linux choisie au sein du système
d'information et à vérifier son ergonomie. C'est durant cette période que les équipes de la DSI
acquièrent la compétence nécessaire à l'administration du nouveau parc et procèdent aux ajustements
fins de l'interface pour garantir une expérience optimale.

=== Extension du périmètre et qualification des usages

Suite à la validation technique, le déploiement s'étend à un panel de volontaires, cela peut
représenter jusqu'à environ 10 % du parc. Cette étape est cruciale pour confronter le poste de
travail GNU/Linux à la réalité diversifiée des métiers de l'organisation. En exposant le système à
un échantillon représentatif, la DSI est en mesure d'identifier les cas d'usage complexes, les
incompatibilités logicielles périphériques ou les besoins spécifiques non détectés lors du cadrage
initial. Cette phase permet de consolider les stratégies de remédiation et de rassurer les futur⸱e⸱s
utilisateur⸱rice⸱s grâce à l'existence d'une base installée fonctionnelle et visible au sein de
chaque service.

=== Industrialisation par opportunité de renouvellement

L'industrialisation du déploiement ne s'opère pas par une bascule massive, mais s'inscrit dans le
cycle de vie naturel du matériel informatique. Durant cette période, qui dure généralement quatre
ans ou plus selon les cycles d'amortissement, chaque renouvellement de poste physique est l'occasion
de proposer systématiquement la machine sous GNU/Linux. La stratégie repose ici sur l'incitation
plutôt que la contrainte : l'utilisateur⸱rice conserve la possibilité de refuser et de demander un
poste Windows, mais l'association de GNU/Linux avec un matériel neuf et performant favorise son
adoption. Cette approche permet de faire monter la charge progressivement, d'atteindre une
couverture significative du parc sans heurts, et de mesurer précisément la résistance au changement
résiduelle.

=== Inversion de la norme et gestion des exceptions

La dernière phase intervient lorsque la masse critique d'utilisateur⸱rice⸱s est atteinte et que la
maturité de la solution est avérée. La logique de mise à disposition du poste s'inverse alors pour
instituer le poste de travail GNU/Linux comme le standard par défaut de l'organisation. Dès lors,
l'attribution d'un poste Windows ne relève plus d'un choix mais devient une exception qui doit être
formellement justifiée par des impératifs métiers bloquants ou des incompatibilités logicielles
insolubles. Généralement les besoins métiers spécifiques nécessitent un maintien autour de 10 % à 15
% des postes Windows pour des usages spécifiques.

Cette méthode de déploiement progressive permet de migrer la majorité de l'organisation vers un
environnement GNU/Linux tout en assurant la continuité opérationnelle sans contraindre ni brusquer
les utilisateur⸱rice⸱s.

== Accessibilité numérique

L'adoption d'un poste de travail GNU/Linux ne saurait se faire au détriment de l'inclusion. Si la
migration répond à des impératifs de souveraineté et d'écologie dans le cadre de la Responsabilité
Sociétale des Entreprises (RSE), elle doit également garantir l'accessibilité numérique pour toutes
et tous. Les environnements de bureau GNU/Linux modernes intègrent nativement des technologies
d'assistance conformes aux standards internationaux (lecteur d'écran Orca, gestion des contrastes
élevés, loupe, navigation au clavier). De plus, la nature ouverte des solutions retenues constitue
un atout majeur par rapport aux solutions propriétaires : elle offre la possibilité technique
d'adapter ou de modifier le code des interfaces pour répondre à des besoins spécifiques de handicap,
sans dépendre du bon vouloir ou de la feuille de route d'un éditeur tiers.

Cependant, le fonctionnement des technologies d’assistance ne se limite pas au niveau du système
d’exploitation, et concerne toute la chaîne applicative : leur disponibilité au niveau du système
n’emporte pas nécessairement leur fonctionnement au sein des diverses applications utilisées. Ainsi
si les applications les plus communes et utilisées bénéficient d’un bon niveau de support, ce n’est
pas le cas de logiciels moins courants, pour lesquels aucune attention particulière n’a été apportée
par les éditeurs de ces solutions. En particulier, si l’accessibilité des navigateurs web est
globalement satisfaisante, c’est très loin d’être le cas pour les applications et contenus accédés
via ces navigateurs.

== Continuité de service et blocages techniques résiduels

L’approche dogmatique visant une éradication totale des systèmes propriétaires est à proscrire au
profit d’un pragmatisme technique garantissant la continuité des opérations. Il est nécessaire de
reconnaître que certaines applications métiers spécifiques, ne disposent pas d’équivalents libres.
Pour ces périmètres incompressibles, la DSI peut mettre en œuvre des solutions de virtualisation ou
d’accès distant (VDI, usage de protocoles RDP via des clients comme Remmina), permettant aux
utilisateur⸱rice⸱s d’accéder à leurs applications Windows critiques depuis leur environnement
GNU/Linux de manière transparente.

Cette architecture hybride permet de contourner les blocages techniques sans remettre en cause la
stratégie globale de migration. Parallèlement, l’organisation, pour palier ces différents blocages
peut arbitrer entre le développement interne de solutions, la collaboration avec les communautés du
logiciel libre ou le recours au support d'éditeurs spécialisés. Cette gestion au cas par cas assure
que la souveraineté technologique ne se construit pas au détriment de la qualité de service
informatique.

#figure(
  image("../assets/Roadmap.png", width: auto),
  caption: [Roadmap conduite du changement],
) <schema_roadmap>
