# Bibliotheca Liturgica

Bibliotheca Liturgica is a small static catalogue of liturgical books and sacred texts. GitHub Pages builds the website with Jekyll; the design uses a simple page layout, a small stylesheet, and direct links to the PDF editions.

## Website

The homepage is `index.md`, with direct links to the PDF editions. PDF files are stored under `documents/` and linked with Jekyll's `relative_url` filter so they work under the GitHub Pages project path.

The GitHub Actions workflow in `.github/workflows/jekyll.yml` builds and deploys the site. To preview locally, install Jekyll and run:

```sh
jekyll serve --baseurl ""
```

To add an edition, place its PDF under `documents/` and add a Markdown link to `index.md` using the path from the site root with the `relative_url` filter.

## TeX editions

The `liturgia/benediction/` directory contains XeLaTeX source files for English, Latin, and Chinese editions of the Benediction of the Blessed Sacrament. Each language has its own subdirectory and `.tex` file. From the repository root, compile one with:

```sh
xelatex liturgia/benediction/benediction-english/benediction-english.tex
```

Replace `english` with `latin` or `chinese` for the other editions. The English and Latin sources request Palatino; the Chinese source requests Songti TC. The `lettrine` package source used by these documents is in `texmf/tex/latex/lettrine/`.

The Latin Novus Ordo Mass source and its `liturg` and Babel Latin support files are in `liturgia/sancta-missa/novus-ordo/novus-ordo-latin/`. Build it from the repository root with:

```sh
latexmk liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex
```

The Cantonese Romanization source is in `liturgia/sancta-missa/novus-ordo/novus-ordo-cantonese-romanization/`. Build either Novus Ordo source from the repository root with `latexmk -xelatex path/to/source.tex`. After a successful build, the repository's `.latexmkrc` updates the matching PDF in `documents/sancta-missa/novus-ordo/`, so the source PDF and website copy stay in sync. Use `latexmk` (or the editor's `latexmk` build recipe); a direct `xelatex` command does not run the post-build hook. The shared `lettrine` package remains in `texmf/tex/latex/lettrine/`.
