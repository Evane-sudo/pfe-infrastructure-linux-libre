// main.typ

#import "conf.typ": project

#show: project.with(
  title: "Audit de souveraineté : Poste de Travail",
  subtitle: "Analyse de dépendance et scénarios de migration autour du poste bureautique Linux",
  authors: (
    "Luca Soler",
    "Antoine Grenouillet",
    "Matteo Demichele",
    "Naël Michot",
    "Alexis Lulin",
    "Evane Lipou",
  ),
  version: "1.0",
  date: "24 Novembre 2025",
)

// --- Inclusion des chapitres ---

#include "chapters/02-context.typ"
#include "chapters/03-methodology.typ"
#include "chapters/04-state-of-play.typ"
#include "chapters/05-compare.typ"


#bibliography("data/references.bib", title: "Bibliographie", style: "ieee")
