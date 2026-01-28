#import "@preview/glossarium:0.5.10": make-glossary, print-glossary, register-glossary
#import "./data/glossary.typ": glossary-entries

#import "layout.typ": project

#show: project.with(
  title: "Étude de la souveraineté numérique autour du poste de travail bureautique",
  subtitle: "De la dépendance technologique à la maîtrise opérationnelle : analyse et scénarios de migration.",
  description: [
    Cette étude est un livrable du projet de fin d'études de six étudiants de l'#link(
      "https://ece.fr",
    )[ECE], sous le pilotage d'#link("https://edf.fr")[EDF], au bénéfice d'EDF ; sa publication se
    fait dans le cadre de ce partenariat.
  ],
  authors: (
    "Luca Soler",
    "Antoine Grenouillet",
    "Matteo Demichele",
    "Naël Michot",
    "Alexis Lulin",
    "Evane Lipou",
  ),
  version: "0.0",
  date: datetime.today(),
)

// Initialisation du glossaire
#show: make-glossary
#register-glossary(glossary-entries)

#include "chapters/01-executive-summary.typ"
#include "chapters/02-context.typ"
#include "chapters/03-methodology.typ"
#include "chapters/04-state-of-play.typ"
#include "chapters/06-change-management.typ"
#include "chapters/05-compare.typ"
#include "chapters/07-migration-process.typ"

#heading(level: 1, numbering: none)[Glossaire]
#print-glossary(glossary-entries)

#bibliography("data/references.bib", title: "Bibliographie", style: "ieee")
