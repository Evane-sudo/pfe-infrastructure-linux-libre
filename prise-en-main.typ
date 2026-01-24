#import "layout.typ": *

// Macros pour les boîtes d'alerte (Style personnalisé)
#let alert-box(title, body) = {
  block(
    fill: rgb("#ffebee"), // Fond rouge clair
    stroke: (left: 4pt + accent-color),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
    [
      #text(weight: "bold", fill: accent-color)[⚠ #title] \
      #v(0.2em)
      #body
    ],
  )
}

#let tip-box(title, body) = {
  block(
    fill: rgb("#e8f5e9"), // Fond vert clair
    stroke: (left: 4pt + rgb("#27ae60")),
    inset: 12pt,
    radius: 4pt,
    width: 100%,
    [
      #text(weight: "bold", fill: rgb("#27ae60"))[💡 #title] \
      #v(0.2em)
      #body
    ],
  )
}

#show: project.with(
  title: "Guide de Prise en Main",
  subtitle: "Indice d'Autonomie Stratégique (IAS)",
  description: "Document de prise en main et méthodologie d'audit",
  authors: (
    "Luca Soler",
    "Antoine Grenouillet",
    "Matteo Demichele",
    "Naël Michot",
    "Alexis Lulin",
    "Evane Lipou",
  ),
  version: "1.0",
  date: datetime.today(),
)

= Introduction & Contexte

L'Indicateur d'Autonomie Stratégique (IAS) est né d'un constat critique : dans un monde
numériquement instable, le choix d'un logiciel n'est plus une simple décision technique, mais un
acte de souveraineté.

== Un contexte de dépendance critique

L'hégémonie des géants du numérique (notamment américains), couplée à l'instabilité géopolitique
actuelle, impose une réévaluation urgente de nos stratégies. La dépendance aux technologies
propriétaires n'est plus une option de confort, mais un risque systémique pour les organisations
européennes, articulé autour de trois menaces :

1. *Le Risque Juridique (Extraterritorialité) :* Via des dispositifs comme le *Cloud Act* ou les
  procédures FISA, les autorités américaines disposent de leviers légaux pour accéder aux données
  hébergées par leurs entreprises, peu importe la localisation physique des serveurs en Europe.
2. *Le Risque Opérationnel (Perte de maîtrise) :* Les stratégies d'hybridation imposées par les
  éditeurs (comme sur le poste de travail Windows) opèrent un transfert de contrôle. Les identités,
  les clés de chiffrement et les données échappent progressivement à l'organisation.
3. *Le Risque Environnemental (Obsolescence) :* Les cycles de renouvellement matériel imposés (ex:
  la transition forcée vers Windows 11 rendant obsolètes des millions de PC fonctionnels)
  contredisent frontalement les engagements RSE de sobriété numérique.

== La réponse : Objectiver la Souveraineté

Face à ces constats, les décideurs se heurtent souvent au "Sovereign Washing" : un brouillage
marketing où chaque solution prétend offrir sécurité et indépendance.

L'objectif de ce projet est de dépasser les promesses commerciales pour fournir une métrique fiable.
L'*IAS* agit comme un "Yuka de la souveraineté numérique".

Il ne s'agit pas d'opposer dogmatiquement le libre au propriétaire, mais de mesurer objectivement le
*degré de dépendance* (score de 0 à 100) qu'implique l'usage d'une solution. Cet outil permet de
transformer une intuition politique en un critère de choix rationnel et mesurable.

= Vue d'ensemble : Les 6 Piliers

L'évaluation repose sur une approche générale : la souveraineté ne se limite pas à la nationalité de
l'éditeur. Pour calculer le score, l'IAS analyse 6 dimensions critiques.

// Tu pourras insérer ton image ici avec #image("chemin/vers/image.png")

1. *AS1 | Maîtrise des données & Juridiction :*
  Sommes-nous protégés contre l'ingérence d'États tiers ?
  - _Critères clés :_ Nationalité de l'éditeur, localisation de l'hébergement, chiffrement et
    exposition aux lois extraterritoriales (Cloud Act/FISA).

2. *AS2 | Gouvernance :*
  Qui décide réellement du futur de nos outils ?
  - _Critères clés :_ Structure juridique, origine des capitaux, transparence de la roadmap et
    risques de rachat.

3. *AS3 | Licence & Ouverture :*
  Avons-nous le droit de voir, modifier et pérenniser le code ?
  - _Critères clés :_ Nature de la licence (Propriétaire vs Libre), accessibilité réelle du code
    source pour audit, droit de "fork".

4. *AS4 | Interopérabilité & Réversibilité :*
  Pouvons-nous changer de solution sans douleur ?
  - _Critères clés :_ Usage de standards ouverts, documentation des API, facilité d'export complet
    des données (anti-verrouillage).

5. *AS5 | Coût & Support :*
  Maîtrisons-nous la trajectoire financière et technique ?
  - _Critères clés :_ Prédictibilité du modèle économique et existence d'un écosystème de
    prestataires indépendants de l'éditeur.

6. *AS6 | Pérennité & Sobriété :*
  La solution est-elle durable et responsable ?
  - _Critères clés :_ Dynamisme de la communauté, diversité des financements, éco-conception et
    lutte contre l'obsolescence matérielle.

= Prérequis & Outillage

L'évaluation a été conçue pour être accessible à tous, sans nécessiter d'environnement complexe.

== Matériel nécessaire

- *Le logiciel :* Nous recommandons vivement l'usage de *LibreOffice Calc* (Logiciel Libre).
  - *Pourquoi ?* Bien que le fichier soit ouvrable avec Microsoft Excel, l'usage d'une suite
    bureautique libre est cohérent avec la démarche de souveraineté prônée par ce projet. De plus,
    la mise en forme et certaines formules sont optimisées pour le format natif OpenDocument (.ods).

- *Le fichier Template :* Le cœur de la méthodologie se trouve dans le fichier :
  `questionnaire-ias-v1.0-template.ods`
  _(Situé à la racine du dossier de livrables ou dans le dossier `/assets`)_.

#tip-box("Conseil de version", [
  Assurez-vous d'avoir une version récente de LibreOffice (v7.0 ou supérieure) pour garantir le bon
  fonctionnement du tableur.
])

= Déroulement d'un audit (Pas à Pas)

Le fichier est conçu pour comparer plusieurs solutions au sein d'un même document.

== Étape 1 : Comprendre la grille de notation
Ouvrez le fichier et consultez d'abord l'onglet *Référentiel*. C'est votre boussole : il liste tous
les critères et définit précisément ce qui justifie une note de 0, 1, 3 ou 5 pour chacun d'eux.

#image("./assets/onglet-referentiel.png")

== Étape 2 : Préparer l'évaluation d'un logiciel
Pour chaque logiciel à auditer, créez un nouvel onglet dans le tableur.
1. Dupliquez l'onglet modèle (nommé "Grille d'évaluation").
2. Renommez cet onglet avec le nom du logiciel (ex: "Zoom", "Teams").
3. Renseignez les informations de la solution en haut de la grille.

#image("./assets/description-onglet.png")
#image("./assets/description-grille.png")

#tip-box("Comparatif", [
  Vous pouvez créer autant d'onglets que nécessaire. Cela permet de comparer directement plusieurs
  concurrents dans le même fichier.
])

== Étape 3 : Noter la solution
Remplissez la colonne "Réponses" avec la note attribuée pour chaque critère.
- Pour chaque ligne, référez-vous à l'onglet *Référentiel* pour choisir la bonne note (0, 1, 3 ou
  5).
- Si un critère est inadapté (ex: hébergement pour un outil hors-ligne), sélectionnez "Non
  Concerné".
#image("./assets/description-note.png")

== Étape 4 : Lecture des Résultats
Une fois la grille remplie, descendez tout *en bas du tableau* de l'onglet courant. Vous y trouverez
automatiquement calculés :
- Le score de chaque pilier (AS1 à AS6).
- La *Note Globale IAS* de la solution (sur 100).

#image("./assets/description-total.png")

#alert-box("Attention aux zéros", [
  Vérifiez si des critères ont obtenu la note 0 ("Non-Autonome"). Même avec une bonne moyenne
  générale, un 0 peut signaler un point de blocage critique.
])

= Évolution de la méthodologie

La méthodologie IAS est conçue pour être vivante. Si vous souhaitez adapter l'outil ou affiner les
critères, voici la marche à suivre.

== Mettre à jour l'outil d'audit
Le fichier `questionnaire-ias-v1.0-template.ods` contient la logique applicative. Toute modification
théorique doit être reportée ici.

=== Ajouter un critère ou une catégorie
Les piliers sont structurés de manière séquentielle dans les onglets :
1. *Référentiel :* Insérez une nouvelle ligne à l'endroit désiré (au sein d'un pilier existant).
  Renseignez les définitions pour les notes 0, 1, 3 et 5.
2. *Grille d'évaluation :* Insérez la même ligne au même endroit. Vérifiez que les formules de
  calcul des totaux (en bas de chaque section) incluent bien cette nouvelle ligne.

=== Modifier le système de notation
Si vous souhaitez changer les valeurs (ex: remplacer 0/1/3/5 par 0/10/20/30) :
1. Faites la modification visuelle dans l'onglet *Référentiel*.
2. Mettez à jour les listes déroulantes (Validation des données) dans l'onglet *Grille
  d'évaluation*.

=== Créer un nouveau Pilier (ex: AS7)
Puisque les piliers sont listés les uns à la suite des autres, la procédure est similaire à l'ajout
d'un critère, mais à plus grande échelle.

1. *Onglet Référentiel :* Ajoutez votre nouveau bloc de critères (titre du pilier + lignes de
  critères) à la suite des piliers existants (après AS6).
2. *Onglet Grille d'évaluation :* Reproduisez cette structure (Titre + Lignes) à la suite du
  tableau.
3. *Calculs :* Créez une colonne pour "Pilier AS7" en bas dans "total" pour afficher la note.
4. *Synthèse :* N'oubliez pas d'ajouter les valeurs de ce pilier dans la formule de la note finale.

= Bonnes Pratiques & Pièges à éviter

Voici les retours d'expérience de l'équipe de conception. Lisez ceci pour pérenniser l'outil.

#v(1em)

#alert-box("Le piège de la Performance", [
  *Ne confondez pas IAS et Qualité.* \
  Une solution comme Microsoft 365 peut avoir une excellente ergonomie mais un score IAS très
  faible. L'IAS ne dit pas "C'est un mauvais logiciel", il dit *"C'est un logiciel qui vous rend
  dépendant"*.
])

#v(1em)

#alert-box("Le piège du Moyennage", [
  Nous avons interdit les notes intermédiaires (2 ou 4). Ne tentez pas de "lisser" les notes. Le
  passage du statut "Code Fermé" (0) à "Open Source" (3) est un effort majeur qui doit être valorisé
  par un saut de points.
])

#v(1em)

#tip-box("Astuce : La pondération dynamique", [
  N'ayez pas peur de marquer des critères comme "Non Concerné". Cela permet d'avoir une note juste
  qui ne pénalise pas un outil pour une fonctionnalité qu'il n'a pas vocation à remplir.
])

= Conclusion

L'IAS n'est pas une fin en soi, mais un point de départ. Plus qu'un simple outil de notation, ce
projet est une *boussole* pour naviguer dans un écosystème numérique de plus en plus complexe et
politisé.

En reprenant ce travail, vous n'héritez pas seulement d'un tableur, mais d'une *méthodologie de
contre-pouvoir*. Vous donnez aux décideurs les moyens de voir au-delà du marketing pour mesurer la
réalité de leurs dépendances.

*Votre mission pour la suite :*
- *Gardez l'outil vivant :* La technologie évolue vite (IA générative, Informatique Quantique...).
  Nos critères d'aujourd'hui seront peut-être obsolètes demain. N'hésitez pas à remettre en cause
  nos choix, à modifier les barèmes et à ajouter de nouveaux piliers.
- *Soyez critiques :* La souveraineté est un combat permanent. Ne prenez aucune "évidence" technique
  pour acquise si elle implique une perte de maîtrise.
- *Diffusez la méthode :* Une méthodologie ne vaut que si elle est partagée.

Nous avons posé les premières briques d'une informatique plus libre et résiliente. C'est désormais à
vous de construire la suite.

