---
layout: default
title: Home
---

## Liturgical books and sacred texts

Some liturgical books and sacramental texts built with LaTeX and complied in PDF.

### Order of Holy Mass

- [Latin — Novus Ordo Missæ (PDF)]({{ '/documents/sancta-missa/novus-ordo/novus-ordo-latin.pdf' | relative_url }}){:target="_blank" rel="noopener"}

  A Latin reference to the ordinary of the Roman Mass in the Novus Ordo, with practical rubrics and Eucharistic Prayers I and II. Day-specific readings, chants, and prayers are not included. Prepared for private study and reference; it is not an official liturgical book or intended for public celebration.

### Benediction of the Blessed Sacrament

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- [{{ edition.languageName }} — {{ edition.title }} (PDF)]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
{% endfor %}
{: #edition-list }
