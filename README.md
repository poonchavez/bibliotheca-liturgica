# Bibliotheca Liturgica

A small digital catalogue for liturgical books and sacred texts. Astro renders the styled website, while the Markdown records in `_documents/` are also a Jekyll collection.

## Astro

```sh
npm install
npm run dev
```

Build the static site with `npm run build`. The build copies PDFs from `documents/` into `public/documents/` so Astro can serve them.

## Jekyll

The same `_documents/` entries are available to Jekyll through `_config.yml` as the `documents` collection. Run `jekyll serve` to serve the collection pages and the simple Markdown catalogue at the repository root.

Add another edition by creating a Markdown file in `_documents/` with the same front matter fields as the existing entries, then put its PDF in `documents/`.
