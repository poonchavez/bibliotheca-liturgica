#!/bin/sh
set -eu

pdf_path=${1:?latexmk did not provide the generated PDF path}
tex_path=${2:?latexmk did not provide the source path}

case "$tex_path" in
  liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex|*/liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex)
    edition=novus-ordo-latin ;;
  novus-ordo-latin.tex)
    case "$PWD" in
      */liturgia/sancta-missa/novus-ordo/novus-ordo-latin) edition=novus-ordo-latin ;;
      *) exit 0 ;;
    esac ;;
  liturgia/sancta-missa/novus-ordo/novus-ordo-cantonese-romanization/novus-ordo-cantonese-romanization.tex|*/liturgia/sancta-missa/novus-ordo/novus-ordo-cantonese-romanization/novus-ordo-cantonese-romanization.tex)
    edition=novus-ordo-cantonese-romanization ;;
  novus-ordo-cantonese-romanization.tex)
    case "$PWD" in
      */liturgia/sancta-missa/novus-ordo/novus-ordo-cantonese-romanization) edition=novus-ordo-cantonese-romanization ;;
      *) exit 0 ;;
    esac ;;
  *) exit 0 ;;
esac

case "$pdf_path" in
  */"$edition".pdf|"$edition".pdf) ;;
  *) exit 0 ;;
esac

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
case "$pdf_path" in
  /*) source_pdf=$pdf_path ;;
  *) source_pdf=$PWD/$pdf_path ;;
esac
target_pdf=$repo_root/documents/sancta-missa/novus-ordo/$edition.pdf

if [ ! -f "$source_pdf" ]; then
  printf 'Build succeeded, but generated PDF was not found: %s\n' "$source_pdf" >&2
  exit 1
fi
cp "$source_pdf" "$target_pdf"
printf 'Updated website PDF: %s\n' "$target_pdf"
