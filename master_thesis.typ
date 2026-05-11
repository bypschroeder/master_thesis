// =============================================================================
// Masterarbeit – HAW Hof
// =============================================================================
// Compile with:  typst compile Masterarbeit.typ
// Watch mode:    typst watch Masterarbeit.typ
// =============================================================================

#import "template.typ": thesis

#show: thesis.with(
  // -- Thesis metadata --------------------------------------------------------
  title: "Evaluation and Integration of Generative AI Solutions for Automated Product Photography in E-Commerce",
  subtitle: "",
  doctype: "Master Thesis",
  date: datetime(year: 2026, month: 4, day: 9),

  // -- Author info ------------------------------------------------------------
  author: "Patrick Schröder",
  matrnr: "00871921",
  author-street: "Kornbergstraße",
  author-number: "12",
  author-zip: "95183",
  author-place: "Feilitzsch",

  // -- University info --------------------------------------------------------
  university: "Hochschule Hof, University of Applied Sciences",
  faculty: "Computer Science",
  course: "Artificial Intelligence and Robotics",
  examiner: "Prof. Dr. Christian Groth",
  uni-street: "Alfons-Goppel-Platz",
  uni-number: "1",
  uni-zip: "95028",
  uni-place: "Hof",

  // -- Options ----------------------------------------------------------------
  // logo: "img/haw-hof-logo.png",        // uncomment if you have a logo
  show-sperrvermerk: true,                // set to true if needed
  company: "NKD",                   // only used if sperrvermerk is shown
  language: "en",
  bibliography-file: "src.bib",

  // -- Abbreviations ----------------------------------------------------------
  abbreviations: (
    "API": "Application Programming Interface",
    "HAW": "Hochschule für angewandte Wissenschaften",
    "REST": "Representational State Transfer",
    "HTTP": "Hypertext Transfer Protocol",
  ),
)

// =============================================================================
// CHAPTERS – include your content files here
// =============================================================================

#include "chapters/introduction.typ"
#include "chapters/foundations.typ"
#include "chapters/related_work.typ"
#include "chapters/problem_analysis.typ"
#include "chapters/methodology.typ"
#include "chapters/implementation.typ"
#include "chapters/evaluation.typ"
#include "chapters/discussion.typ"
#include "chapters/conclusion.typ"

// =============================================================================
// APPENDIX
// =============================================================================
#pagebreak()
#heading(level: 1, numbering: none)[Appendix]

#include "chapters/appendix.typ"
