# Bibliotheca Liturgica

Bibliotheca Liturgica is a small static catalogue of liturgical books and sacred texts. GitHub Pages builds the website with Jekyll; the design uses a simple page layout, a small stylesheet, and direct links to the PDF editions.

## Website

The homepage is `index.md`. Catalogue records live in `_documents/`, and the site lists them by their `order` front matter field. PDF files are stored under `documents/` and linked with Jekyll's `relative_url` filter so they work under the GitHub Pages project path.

The GitHub Actions workflow in `.github/workflows/jekyll.yml` builds and deploys the site. To preview locally, install Jekyll and run:

```sh
jekyll serve --baseurl ""
```

Add an edition by creating a Markdown record in `_documents/` with the same front matter fields as an existing record, placing its PDF under `documents/`, and setting the record's `file` value to the path from the site root (for example, `/documents/benediction/benediction-english.pdf`).

## TeX editions

The `liturgia/benediction/` directory contains XeLaTeX source files for English, Latin, and Chinese editions of the Benediction of the Blessed Sacrament. Each language has its own subdirectory and `.tex` file. From the repository root, compile one with:

```sh
xelatex liturgia/benediction/benediction-english/benediction-english.tex
```

Replace `english` with `latin` or `chinese` for the other editions. The English and Latin sources request Palatino; the Chinese source requests Songti TC. The `lettrine` package source used by these documents is in `texmf/tex/latex/lettrine/`.

The Latin Novus Ordo Mass source and its `liturg` and Babel Latin support files are in `liturgia/sancta-missa/novus-ordo/novus-ordo-latin/`. Build it from the repository root with:

```sh
xelatex liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex
```

Copy the generated PDF to `documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf` for publication. The shared `lettrine` package remains in `texmf/tex/latex/lettrine/`.

## Jekyll collection

The `_documents/` directory is configured as a Jekyll collection named `documents`. The same records provide the titles, languages, descriptions, ordering, and PDF paths used on the homepage.
