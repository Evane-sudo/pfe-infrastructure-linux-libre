#import "layout.typ": project

#show: project.with(
  title: "Audit de souveraineté : Poste de Travail",
  subtitle: "Analyse de dépendance et scénarios de migration autour du poste de travail",
  description: [
    Cette étude est un livrable du projet de fin d'études de six étudiants de l'#link(
      "https://ece.fr",
    )[ECE], sous le pilotage d'#link("https://edf.fr")[EDF], au bénéfice de d'EDF ; sa publication
    se fait ddans le cadre de ce partenariat.
  ],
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

#include "chapters/01-executive-summary.typ"
#include "chapters/02-context.typ"
#include "chapters/03-methodology.typ"
#include "chapters/04-state-of-play.typ"
#include "chapters/05-compare.typ"
#include "chapters/06-change-management.typ"
#include "chapters/07-migration-process.typ"

#bibliography("data/references.bib", title: "Bibliographie", style: "ieee")
