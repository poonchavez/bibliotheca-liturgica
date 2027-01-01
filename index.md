---
layout: default
title: Home
---

## Liturgical books and sacred texts

Some liturgical books and sacramental texts built with LaTeX and complied in PDF.

### Order of Holy Mass

Coming soon...

### Benediction of the Blessed Sacrament

<div class="edition-search" hidden>
  <label for="edition-search">Find an edition</label>
  <input id="edition-search" type="search" placeholder="Search by language or title" autocomplete="off" aria-controls="edition-list" aria-describedby="edition-search-status">
  <p id="edition-search-status" class="search-status" aria-live="polite"></p>
</div>

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- [{{ edition.languageName }} — {{ edition.title }} (PDF)]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
{% endfor %}
{: #edition-list }
