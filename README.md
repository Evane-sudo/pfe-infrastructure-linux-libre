# Audit d'Architecture : Souveraineté du Poste de Travail

Ce dépôt contient le code source **Typst** de plusieurs documents d'audit évaluant la dépendance aux
éditeurs propriétaires (notamment Microsoft) et analysant les alternatives souveraines pour le poste
bureautique.

Les documents compris dans ce dépôt sont les suivants :

- Document d'audit de souveraineté.
- Guide de prise en main.

## Document d'audit de souveraineté

Objectifs du rapport :

1. **Cartographier** la dépendance technologique actuelle dans la gestion d'un parc bureautique Windows.
2. **Définir** un Indicateur de Résilience Numérique (IRN).
3. **Comparer** les briques logicielles (OS, Office, Collab) selon l'IRN.
4. **Proposer** des scénarios d'architecture alternatifs.

## Guide de prise en main

L'objectif de ce document est de guider le lecteur dans la mise en pratique de l'Indice d'Autonomie
Stratégique, qui est la méthodologie d'évaluation présentée et définie dans le document d'audit de
souveraineté.

## Génération des documents

Les documents peuvent être générés de deux manières :

- Soit directement avec le [compilateur Typst](https://typst.app/open-source/).
- Soit avec [Nix](https://nixos.org/nix), qui rend la compilation reproductible dans n'importe quel
  environnement.

Pour l'installation de ces deux outils, se référer à leur documentation respective.

### Avec `typst`

```sh
# Compilation des documents, produisant respectivement les fichiers main.pdf et prise-en-main.pdf
typst compile main.typ
typst compile prise-en-main.typ

# Recompilation automatique à chaque modification de fichier avec la fonctionnalité "watch" de Typst
typst watch main.typ
typst watch prise-en-main.typ
```

### Avec `nix`

```sh
# Compilation des documents, produisant un lien symbolique `result` pointant vers le document généré
nix build .#auditDeSouverainete
nix build .#priseEnMain
# Commande abrégée pour le document d'audit de souveraineté (car c'est le document principal)
nix build

# Recompilation automatique à chaque modification de fichier avec la fonctionnalité "watch" de Typst
nix run .#auditDeSouverainete
nix run .#priseEnMain
# Commande abrégée pour le document d'audit de souveraineté (car c'est le document principal)
nix run
```

## Développement

### Formatage du code

Tous les fichiers du dépôt doivent systématiquement être formatés avec la commande `nix fmt`.

### Environnement de développement

La configuration Nix du dépôt offre un environnement de développement accessible via la commande
`nix develop`. Il s'agit d'un shell dans lequel trois scripts de commodité sont rendus disponibles :

- `typst-watch-audit-de-souverainte` : équivalent à `nix run .#auditDeSouverainete`.
- `typst-watch-prise-en-main` : équivalent à `nix run .#priseEnMain`.
- `treefmt` : équivalent à `nix fmt`.

Pour une description de ces commandes Nix, voir la section [Génération des documents avec
Nix](#avec-nix).

### Structure du dépôt

Le dépôt a la structure suivante :

- `main.typ` : Point d'entrée du document d'audit de souveraineté.
- `prise-en-main.typ` : Point d'entrée du guide de prise en main.
- `conf.typ` : Configuration du template (styles, polices, macros).
- `chapters/` : Contenu rédactionnel du document d'audit de souveraineté, découpé par section.
  - `00-cover-page.typ`
  - `01-contexte.typ`
  - `02-methodologie.typ`
  - `03-comparatifs.typ`
  - ...
- `assets/` : Images, graphiques, schémas d'architecture, polices d'écriture.
- `data/` : Données brutes pour les tableaux comparatifs (si externalisées en CSV/JSON).

## Licence

Ce projet est mis à disposition selon les termes de la **Licence Creative Commons Attribution -
Partage dans les Mêmes Conditions 4.0 International (CC BY-SA 4.0)**.

[![Licence CC BY-SA 4.0](https://licensebuttons.net/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/deed.fr)
