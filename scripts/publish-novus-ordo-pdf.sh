#!/bin/sh
set -eu

pdf_path=${1:?latexmk did not provide the generated PDF path}
tex_path=${2:?latexmk did not provide the source path}
case "$tex_path" in
  liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex|*/liturgia/sancta-missa/novus-ordo/novus-ordo-latin/novus-ordo-latin.tex) ;;
  novus-ordo-latin.tex)
    case "$PWD" in
      */liturgia/sancta-missa/novus-ordo/novus-ordo-latin) ;;
      *) exit 0 ;;
    esac ;;
  *) exit 0 ;;
esac

case "$pdf_path" in
  */novus-ordo-latin.pdf|novus-ordo-latin.pdf) ;;
  *) exit 0 ;;
esac

repo_root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
case "$pdf_path" in
  /*) source_pdf=$pdf_path ;;
  *) source_pdf=$PWD/$pdf_path ;;
esac
target_pdf=$repo_root/documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf

if [ ! -f "$source_pdf" ]; then
  printf 'Build succeeded, but generated PDF was not found: %s\n' "$source_pdf" >&2
  exit 1
fi
cp "$source_pdf" "$target_pdf"
printf 'Updated website PDF: %s\n' "$target_pdf"
