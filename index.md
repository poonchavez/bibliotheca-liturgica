---
layout: default
title: Home
---

## Liturgical books and sacred texts

Browse liturgical books and sacred texts prepared for prayer and worship.

### Benediction of the Blessed Sacrament

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- [{{ edition.languageName }} — {{ edition.title }} (PDF)]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
{% endfor %}
