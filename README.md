# Audit d'Architecture : Souveraineté du Poste de Travail

Ce dépôt contient le code source **Typst** du rapport d'audit évaluant la dépendance aux éditeurs propriétaires (notamment Microsoft) et analysant les alternatives souveraines pour le poste bureautique.

## Objectifs du rapport

1. **Cartographier** la dépendance technologique actuelle dans la gestion d'un parc bureautique Windows.
1. **Définir** un Indicateur de Résilience Numérique (IRN).
1. **Comparer** les briques logicielles (OS, Office, Collab) selon l'IRN.
1. **Proposer** des scénarios d'architecture alternatifs.

## Structure du projet

- `main.typ` : Point d'entrée du document (structure globale).
- `conf.typ` : Configuration du template (styles, polices, macros).
- `chapters/` : Contenu rédactionnel découpé par section.
  - 00-cover-page.typ
  - 01-contexte.typ
  - 02-methodologie.typ
  - 03-comparatifs.typ
  - ...
- `assets/` : Images, graphiques et schémas d'architecture.
- `data/` : Données brutes pour les tableaux comparatifs (si externalisées en CSV/JSON).

## Utilisation

### Prérequis techniques

Pour compiler ce rapport, vous devez avoir installé [Typst](https://github.com/typst/typst).

```bash
# Installation (via Cargo)
cargo install typst-cli
```

### Générer le PDF

Pour compiler le rapport en un fichier PDF unique :

```bash
typst compile main.typ rapport_audit.pdf
```

### Mode "Watch" (Développement)

Pour recompiler automatiquement à chaque modification de fichier :

```bash
typst watch main.typ
```

### Avec Nix

Ce dépôt est compatible avec [Nix](https://nixos.org/).

Pour compiler le rapport (un lien symbolique `result` pointant vers le document produit est placé
dans le dossier courant) :

```sh
nix build
```

Pour lancer le mode watch de Typst :

```sh
nix run
```

Pour formater le code source :

```sh
nix fmt
```

Un environnement de développement est aussi mis à disposition. Il met dans le `PATH` le binaire
`typst`, ainsi qu'un script de commodité `typst-watch`, équivalent à `nix run`, qui permet
d'exécuter `typst watch` avec les bons paramètres (notamment les variables d'environnement vers les
polices d'écritures). Un autre script de commodité `treefmt`, équivalent à `nix fmt`, est aussi
présent pour formater le code (à utiliser à la racine du projet, sans arguments).

Pour entrer dans l'environnement de développement :

```sh
nix develop
```

## Licence

Ce projet est mis à disposition selon les termes de la **Licence Creative Commons Attribution - Partage dans les Mêmes Conditions 4.0 International (CC BY-SA 4.0)**.

[![Licence CC BY-SA 4.0](https://licensebuttons.net/l/by-sa/4.0/88x31.png)](http://creativecommons.org/licenses/by-sa/4.0/deed.fr)
