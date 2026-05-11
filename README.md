# HAW Hof – Master Thesis Typst Template

A Typst template for a Master thesis at [Hochschule für angewandte Wissenschaften Hof](https://www.hof-university.de), based on the [LaTeX Bachelor template](https://github.com/christopher-rossbach/haw-hof-bachelor-latex).

## Project Structure

```
haw-hof-master-typst/
├── Masterarbeit.typ        ← Main file (configure metadata here)
├── template.typ            ← Template logic (title page, layout, styles)
├── src.bib                 ← Bibliography (BibTeX format)
├── README.md
├── img/                    ← Images
│   └── placeholder.svg
└── chapters/               ← Chapter files
    ├── 01-einleitung.typ
    ├── 02-grundlagen.typ
    ├── 03-konzept.typ
    ├── 04-implementierung.typ
    ├── 05-evaluation.typ
    ├── 06-fazit.typ
    └── appendix.typ
```

## How to Use

### 1. Install Typst

```bash
# macOS
brew install typst

# Linux (cargo)
cargo install typst-cli

# Or download from https://github.com/typst/typst/releases
```

### 2. Configure Your Thesis

Open `Masterarbeit.typ` and replace the placeholder values:

- `title`, `subtitle` – your thesis title
- `author`, `matrnr` – your name and matriculation number
- `examiner` – your supervisor
- `faculty`, `course` – your faculty and program
- Address fields for yourself and the university
- `abbreviations` – add your abbreviation dictionary
- `logo` – uncomment and point to your university logo

### 3. Write Content

Edit the files in `chapters/`. Each chapter is a separate `.typ` file.

### 4. Compile

```bash
# Single compile
typst compile Masterarbeit.typ

# Watch mode (auto-recompile on save)
typst watch Masterarbeit.typ
```

## Features

| Feature                      | LaTeX equivalent            |
|------------------------------|-----------------------------|
| Title page                   | `titlepage.tex`             |
| Table of contents            | `\tableofcontents`          |
| List of figures              | `\listoffigures`            |
| List of tables               | `\listoftables`             |
| List of code listings        | `\lstlistoflistings`        |
| Abbreviation glossary        | `glossaries-extra`          |
| Sperrvermerk (optional)      | `sperrvermerk.tex`          |
| Eidesstattliche Erklärung    | custom                      |
| Bibliography (`.bib`)        | `biblatex` + `biber`        |
| Roman → Arabic page numbers  | `\pagenumbering{}`          |
| Centered page number header  | `fancyhdr`                  |
| A4, Times New Roman, 12pt    | `scrartcl` + `mathptmx`     |
| 30/30/30/25 mm margins       | `geometry`                  |
| 1.3× line spacing            | `\renewcommand{\baselinestretch}{1.3}` |
| Sections start on new page   | `\sectionbreak`             |

## LaTeX → Typst Cheat Sheet

| LaTeX                          | Typst                              |
|--------------------------------|------------------------------------|
| `\section{Title}`             | `= Title`                          |
| `\subsection{Title}`          | `== Title`                         |
| `\textbf{bold}`               | `*bold*`                           |
| `\textit{italic}`             | `_italic_`                         |
| `\cite{key}`                  | `@key`                             |
| `\ref{label}`                 | `@label`                           |
| `\label{sec:intro}`           | `<intro>` after heading            |
| `\begin{figure}...\end{figure}` | `#figure(...)`                  |
| `\begin{itemize}...\end{itemize}` | `- item` / `+ item` / `1. item` |
| `\input{file}`                | `#include "file.typ"`              |
| `\footnote{text}`             | `#footnote[text]`                  |
| `\url{...}`                   | `#link("...")` or auto-detected    |

## Tips

- **Font**: Typst ships with many fonts. If Times New Roman is not available
  on your system, change it to `"TeX Gyre Termes"` (a free equivalent) in
  `template.typ`.
- **Bibliography style**: The default is IEEE. Change the `style` parameter
  in `template.typ` if your faculty requires a different citation style.
- **Images**: Place images in the `img/` folder and reference them with
  relative paths like `image("../img/my-figure.png")`.
