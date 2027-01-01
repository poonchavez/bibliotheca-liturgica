# Sancta Missa TeX sources

TeX sources for Sancta Missa editions are kept here. The Latin Novus Ordo source is in `novus-ordo/novus-ordo-latin/`, alongside its `liturg` package and Babel Latin support files.

Build the PDF from the repository root with XeLaTeX:

```sh
xelatex liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex
```

The command writes `novus-ordo-latin.pdf` beside the source. Copy that PDF to `documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf` for the published copy. The `lettrine` package is shared from `texmf/tex/latex/lettrine/`.
