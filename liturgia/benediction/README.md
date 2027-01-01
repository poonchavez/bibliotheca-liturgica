# Benediction TeX sources

This directory contains the XeLaTeX source files for the English, Latin, and Chinese editions of the Benediction of the Blessed Sacrament. Each language has its own subdirectory and `.tex` file.

Compile an edition from the repository root with XeLaTeX, for example:

```sh
xelatex liturgia/benediction/benediction-english/benediction-english.tex
```

Replace `english` with `latin` or `chinese` to compile another edition. The English and Latin sources use Palatino; the Chinese source uses Songti TC. The `lettrine` package source used by these documents is in `texmf/tex/latex/lettrine/`.

Sancta Missa TeX sources, including the Latin Novus Ordo, are documented in `../sancta-missa/README.md`.
