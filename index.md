---
layout: default
title: Home
---

## Liturgical books and sacred texts

Some liturgical books and sacramental texts built with LaTeX and complied in PDF.

### Order of Holy Mass

- [Latin — Novus Ordo Missæ (PDF)]({{ '/documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf' | relative_url }}){:target="_blank" rel="noopener"}

### Benediction of the Blessed Sacrament

{% assign editions = site.documents | where: 'category', 'Benediction' | sort: 'order' %}
{% for edition in editions %}
- [{{ edition.languageName }} — {{ edition.title }} (PDF)]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
  {{ edition.description }}
{% endfor %}
{: #edition-list }
