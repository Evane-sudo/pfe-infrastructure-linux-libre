= Déclinaison opérationnelle de la migration

La transition théorique ayant étant définie dans le chapitre précédent, ce chapitre s'attache à la
déclinaison opérationnelle. Nous allons baser ici la trajectoire de migration sur les solutions
ayant obtenu le meilleur score IAS (Indice d'Autonomie Stratégique) dans notre matrice d'analyse.

== Socle commun et formats ouverts

La première étape consiste à sanctuariser un socle applicatif commun entre les postes Windows et le
futur système d'exploitation GNU/Linux. L'objectif est d'habituer les utilisateur⸱rice⸱s à des outils
libres, et de basculer les formats de fichiers vers des formats ouverts et interopérables.

En prenant le besoin de classification en termes de confidentialité suivant :

#{
  set text(size: 9pt)
  figure(
    table(
      columns: (auto, 1fr, 1fr, 1fr, 1fr),
      inset: 8pt,
      align: (col, row) => if col == 0 { left + horizon } else { center + horizon },
      stroke: 0.5pt + luma(200),
      fill: (col, row) => if row == 0 { luma(230) } else if calc.even(row) { luma(250) } else {
        white
      },
      table.header([*Niveaux*], [*C0*], [*C1*], [*C2*], [*C3*]),

      [*Confidentialité*],
      [Information \ « Libre »],
      [Information \ « Interne »],
      [Information \ « Restreinte »],
      [Information \ « Confidentielle »],

      [Description],
      [Peut être rendue \ publique sans risque.],
      [Peut être \ diffusée au périmètre de l'entreprise.],
      [Limitée à un projet \ ou une mission \ particulière.],
      [Accessible uniquement \ aux personnes \ nommément \ désignées.],

      [*Protection*],
      [Marquage],
      [Marquage du \ document et \ corps du message],
      [Marquage \ + Chiffrement],
      [Marquage \ + Chiffrement \ qualifié ANSSI],
    ),
    caption: "Matrice de confidentatialité pour échanger des données",
  )
}

=== Brique fonctionnelle : Stockage et partage

Nextcloud ayant obtenu le meilleur score IAS pour la brique fonctionnelle stockage et partage, nous
basons notre scénario de migration sur cet outil. Au-delà du stockage, la solution offre une réponse
native aux exigences de la Politique de Marquage et de Protection de l'Information (@MPIP).

== Gestion de l'héritage MPIP

L'obstacle technique le plus critique lors d'une migration hors de Onedrive et Sharepoint concerne
la gestion des étiquettes de sensibilité Microsoft @MPIP (*Microsoft Purview Information
Protection*) @microsoft_mpip. Ce dispositif, qui couple classification et chiffrement, crée une
adhérence forte à l'écosystème Azure Active Directory : les documents chiffrés deviennent
techniquement illisibles en dehors de la suite MS Office et sans une authentification Microsoft
active.

Dans une stratégie de migration vers des solutions souveraines et open source (LibreOffice,
Nextcloud), cette protection constitue un point de blocage majeur, rendant les archives
inaccessibles.

Pour garantir la pérennité et l'interopérabilité du patrimoine documentaire, il est impératif lors
de la migration procéder à une opération retrait complet des étiquettes de confidentialité et du
chiffrement associé afin de pouvoir les transférer vers Nextcloud.

Des solutions techniques d'automatisation existent pour traiter les volumes importants de données
sans intervention manuelle :
- L'utilisation de scripts PowerShell administrateur permet d'itérer sur l'ensemble des
  bibliothèques SharePoint et OneDrive pour retirer programmatiquement les étiquettes
  @mpip_removal_powershell.
- Les retours d'expérience communautaires confirment la faisabilité de cette désactivation globale
  pour préparer l'export des données brutes vers le nouveau système @microsoft_migration_mpip
  @mpip_removal_reddit.

Une fois cette opération réalisée, les documents retrouvent un format ouvrable en dehors de
l'écosystème Microsoft, prêts à être ingérés par Nextcloud et re-classifiés selon la politique
interne de l'organisation.

=== Gestion des politiques de classification et de chiffrement des documents

Nextcloud intègre nativement des mécanismes permettant de décliner opérationnellement les niveaux de
confidentialité (C0 à C3) définis précédemment. Cette implémentation s'appuie sur deux piliers
fonctionnels :

- *Les Étiquettes Système (System Tags) :* Elles permettent le marquage des données. Contrairement
  aux étiquettes utilisateurs, celles-ci sont administrées centralement et peuvent être invisibles
  pour l'utilisateur final. Ce mécanisme répond à l'exigence de "Marquage" du @MPIP, notamment via
  le module de balisage automatisé (Automated Tagging) @nextcloud_automated_tagging.
- *Le Contrôle d'Accès aux Fichiers (File Access Control) :* Ce moteur de règles permet d'appliquer
  des restrictions dynamiques basées sur les étiquettes (ex: interdire le partage public d'un
  document marqué "C3" ou bloquer l'accès depuis une IP hors du réseau sécurisé)
  @nextcloud_file_access_control.

=== Stratégie de migration progressive : Le modèle du Ministère Autrichien (BMWET)

Une stratégie de migration progressive est préconisée. Cette approche s'inspire du retour
d'expérience du Ministère Fédéral Autrichien de l'Économie, de l'Énergie et du Tourisme (BMWET), qui
a migré ses 1 200 collaborateur⸱ice⸱s vers Nextcloud pour garantir sa souveraineté numérique
@nextcloud_video_autriche.

==== Le découplage Frontend / Backend

La stratégie mise en œuvre par le BMWET repose sur une architecture hybride transitoire. L'objectif
est de dissocier l'interface utilisateur⸱rice (le *Frontend*) de l'infrastructure de stockage des
données (le *Backend*).

Dans cette configuration, les utilisateur⸱rice⸱s conservent initialement leurs interfaces habituelles
(Microsoft Outlook, Microsoft Teams) pour limiter la friction cognitive et le besoin de formation
immédiat. Tandis que le stockage dans le cloud propriétaire (OneDrive, SharePoint) est
progressivement désactivé et remplacé par Nextcloud, hébergé sur les infrastructures propres de
l'organisation (On-Premise).

Cette intégration est rendue possible, par des connecteurs tiers (tels que l'add-in *Sendent*
@sendent utilisé par le ministère autrichien) qui s'interfacent directement dans les menus
d'Outlook, de Teams et des applications Microsoft (Word, Powerpoint, ...). Concrètement, lorsqu'un⸱e
utilisateur⸱rice envoie une pièce jointe volumineuse ou partage un fichier dans une conversation
Teams, le fichier est stocké de manière transparente sur le serveur Nextcloud sécurisé de
l'organisation, et non sur le cloud public américain.

Par ailleurs, leur retour d'expérience souligne que l'accompagnement direct par les équipes de
Nextcloud et de Sendent a été déterminant pour résoudre les points de blocage techniques. Cette
approche permet d'établir une feuille de route de migration sur le temps long, où chaque phase
renforce l'autonomie de l'organisation sans bloquer la production.

=== Socle commun applicatif

Dans le même temps, il est préconisé de déployer une offre de logiciels libres sur les postes de
travail Windows existants, sans pour autant retirer immédiatement les outils propriétaires
habituels. Cette stratégie vise à acculturer les utilisateur⸱rice⸱s en douceur, en laissant
temporairement le choix de l'outil.

L'objectif est de démontrer la valeur ajoutée des solutions libres par la preuve et l'usage
quotidien, plutôt que par la contrainte administrative.

==== Navigateur Web

La première étape consiste à préinstaller et configurer *Mozilla Firefox* comme alternative à
*Google Chrome* ou *Edge*. Pour inciter à la bascule, la DSI peut configurer Firefox avec des
avantages immédiats pour l'agent⸱e :

- Installation native de bloqueurs de publicités et de traqueurs (ex: uBlock Origin), rendant la
  navigation plus fluide et rapide.
- Paramétrage par défaut des moteurs de recherche respectueux de la vie privée.
- Synchronisation des marque-pages sécurisée.

L'utilisateur⸱rice conserve la liberté d'utiliser Chrome, mais l'expérience "nettoyée" et optimisée
de Firefox agit comme un levier naturel d'adoption.

==== Collaboratif

Une fois la bascule réussie de la brique "Stockage et Partage" vers Nextcloud l'organisation peut
basculer vers un système de messagerie électronique hébergée en interne (Open-Xchange par exemple),
s'affranchissant ainsi progressivement des serveurs Exchange Online.

Il est préconisé de favoriser une transition douce. Comme montré par l'exemple de la migration plus
de 30.000 boîtes mail, effectué par l'état germanique Schleswig-Holstein @schleswig_email_migration
le montre, *Mozilla Thunderbird* peut être déployé et configuré par défaut sur les postes Windows.
Dans un premier temps ce dernier est relié à Exchange Online ce qui permet d'habituer les
utilisateur⸱rice⸱s à son interface. Une fois la bascule vers une messagerie internalisée, la
configuration de *Mozilla Thunderbird* sera adaptée afin de pouvoir se connecter de manière
transparente au nouvel environnement mail.

==== Messagerie instantanée

Dans la même veine, en remplacement des solutions de discussion propriétaires (Microsoft Teams),
l'organisation va basculer ses échanges temps réel vers *Element* (basé sur le protocole standard
Matrix).

D'un point de vue opérationnel, cette transition repose sur l'internalisation du service via le
déploiement d'un serveur Matrix au sein du système d'information de l'organisation, garantissant
ainsi la relocalisation de l'historique des conversations et une souveraineté totale sur les
métadonnées. Sur le plan de la sécurité, l'architecture bascule vers un modèle où le chiffrement de
bout en bout (E2EE), activé par défaut, rend les échanges techniquement inaccessibles aux
administrateur⸱ice⸱s eux-mêmes. Enfin, la fluidité des interconnexions est assurée par le mécanisme
de fédération, qui permet de collaborer directement avec d'autres entités externes compatibles sans
la lourdeur administrative de la gestion des comptes invités.

==== Suite bureautique

Sur le volet production documentaire, l'objectif est d'habituer les équipes à l'interface et aux
formats libres avant la migration du système d'exploitation.

- *Format par défaut :* *LibreOffice* est installé sur tout le parc et défini comme programme par
  défaut pour les formats ouverts (ODF).
- *Ergonomie adaptative :* L'interface "à onglets" est activée pour offrir une expérience visuelle
  proche du ruban Microsoft, réduisant la friction pour les habitués.
- *Cohabitation :* La suite Microsoft Office reste disponible pour traiter les documents hérités
  complexes (macros VBA), mais n'est plus l'outil privilégié pour les nouveaux documents.

Cette phase de tuilage permet aux équipes de valider l'adhésion aux interfaces libres (Thunderbird,
Firefox, LibreOffice) sur le parc Windows actuel. Elle permet de réduire considérablement le choc
cognitif lors de la future bascule vers un système d'exploitation GNU/Linux, l'environnement
applicatif étant déjà familier et maîtrisé.

== Transition au niveau du système d'exploitation

Une fois le découplage entre le système d'exploitation et les logiciels effectué, le socle
applicatif commun adopté par la majorité des utilisateur⸱rice⸱s, la migration du système
d'exploitation peut s'engager.

=== Phase 1 : Validation technique (POC)

Cette étape initiale cible un périmètre restreint (volontaires + management). L'objectif est surtout
politique, il faut montrer la viabilité de la solution par l'exemplarité de la hiérarchie et en
levant les potentiels blocages techniques critiques.

=== Phase 2 : Pilote et confrontation aux métiers

Le périmètre est étendu à un échantillon représentatif de la diversité des métiers, sur la base du
volontariat.

L'objectif est de découvrir les usages non couverts par des applications natives compatibles avec
Linux. Pour chaque blocage identifié, une solution technique est actée (virtualisation de
l'application Windows, accès via un bureau distant, ou recherche d'équivalent web) avant de passer à
l'échelle supérieure.

=== Phase 3 : Industrialisation par opportunité de renouvellement

C'est la phase critique de massification. Elle s'adosse au cycle naturel de renouvellement du
matériel (20 à 25% du parc par an) pour éviter une campagne de migration massive et coûteuse.

Tout⸱e collaborateur⸱ice éligible au renouvellement de son ordinateur se voit proposer par défaut un
modèle sous GNU/Linux. Le poste Windows reste disponible, mais uniquement sur demande explicite,
inversant ainsi la charge de l'inertie.

Il faut prévoir un utilitaire permettant de migrer les données locales du poste de travail Windows
vers le poste de travail GNU/Linux. Pour ce qui est des logiciels du socle commun applicatif,
l'utilisateur⸱rice retrouvera les mêmes outils que sur son poste Windows.

=== Phase 4 : Inversion de la norme

Une fois la masse critique atteinte (généralement après 2 ans), le poste GNU/Linux devient le
standard unique. L'attribution d'un poste Windows devient une dérogation technique qui doit être
justifiée par un impératif métier bloquant (incompatibilité logicielle avérée sans contournement
possible) et validée par la direction.
