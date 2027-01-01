---
layout: default
title: Home
---

## Liturgical books and sacred texts

Some liturgical books and sacramental texts built with LaTeX and complied in PDF.

### Order of Holy Mass

Coming soon...

### Benediction of the Blessed Sacrament

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- [{{ edition.languageName }} — {{ edition.title }} (PDF)]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
{% endfor %}
{: #edition-list }
