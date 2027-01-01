# Bibliotheca Liturgica

Bibliotheca Liturgica is a small digital catalogue of liturgical books and sacred texts. It brings together a static website, Markdown catalogue records, source files for printable editions, and their PDF documents.

## Website

The site is built with [Astro](https://astro.build/). Its catalogue entries are Markdown files in `_documents/`; the PDFs they describe are stored in `documents/`. During the Astro build, `scripts/copy-documents.mjs` copies those PDFs into `public/documents/` for the generated site.

Install the JavaScript dependencies and start a local development server:

```sh
npm install
npm run dev
```

Create a production build with:

```sh
npm run build
```

To add a catalogue entry, create a Markdown file in `_documents/` using the front matter fields from an existing entry, then add the corresponding PDF under `documents/`.

## TeX editions

The `liturgia/benediction/` directory contains the TeX source for the Benediction of the Blessed Sacrament in English, Latin, and Chinese. Each edition is an independent A5 booklet source and is intended to be compiled with **XeLaTeX**. XeLaTeX is needed for `fontspec` and for the Chinese edition's line-breaking settings.

From the repository root, compile an edition with:

```sh
xelatex liturgia/benediction/benediction-english/benediction-english.tex
xelatex liturgia/benediction/benediction-latin/benediction-latin.tex
xelatex liturgia/benediction/benediction-chinese/benediction-chinese.tex
```

The generated PDF is written beside the corresponding `.tex` file. The English and Latin editions request the Palatino font; the Chinese edition requests Songti TC. Install those fonts on your system, or change `\setmainfont` in the relevant source to a font you have installed.

### LaTeX classes and packages

The sources use the standard `book` document class at 11 pt on A5 paper. They load these packages:

| Package | Use |
| --- | --- |
| `geometry` | Sets the page margins to 1.3 cm. |
| `fontspec` | Selects system fonts through XeLaTeX. |
| `xcolor` | Colors headings, rubrics, and versicle/response markers. |
| `multicol` | Lays out the service in two columns. |
| `microtype` | Improves typographic spacing and justification. |
| `lettrine` | Creates decorative dropped initials. |

The project includes its `lettrine` package source at `texmf/tex/latex/lettrine/lettrine.sty`, so that package does not need to be installed separately. The other packages are supplied by a typical LaTeX distribution such as TeX Live or MiKTeX. `book` is a standard LaTeX class rather than a separate package.

## Jekyll

The `_documents/` directory is also configured as a Jekyll collection named `documents` in `_config.yml`. To serve the collection with Jekyll, install Jekyll and run:

```sh
jekyll serve
```
