# Sancta Missa TeX sources

TeX sources for Sancta Missa editions are kept here. The Novus Ordo sources are in `novus-ordo/novus-ordo-latin/` and `novus-ordo/novus-ordo-cantonese-romanization/`.

Build either edition from the repository root with `latexmk -xelatex` and its source path, for example:

```sh
latexmk -xelatex liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex
latexmk -xelatex liturgia/sancta-missa/novus-ordo/novus-ordo-cantonese-romanization/novus-ordo-cantonese-romanization.tex
```

After each successful build, the repository's `.latexmkrc` automatically copies that edition's generated PDF to the matching file in `documents/sancta-missa/novus-ordo/`. Use `latexmk` (including the editor's `latexmk` recipe) instead of direct `xelatex` so the copy hook runs. The `lettrine` package is shared from `texmf/tex/latex/lettrine/`.
