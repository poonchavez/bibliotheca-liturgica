# Sancta Missa TeX sources

TeX sources for Sancta Missa editions are kept here. The Latin Novus Ordo source is in `novus-ordo/novus-ordo-latin/`, alongside its `liturg` package and Babel Latin support files.

Build the PDF from the repository root with `latexmk`:

```sh
latexmk liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex
```

After a successful build, the repository's `.latexmkrc` automatically copies the generated PDF to `documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf` for the website. Use `latexmk` (including the editor's `latexmk` recipe) rather than direct `xelatex` so the copy hook runs. The `lettrine` package is shared from `texmf/tex/latex/lettrine/`.
