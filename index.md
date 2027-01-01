---
layout: default
title: Home
---

# Liturgical books and sacred texts

A growing collection of editions prepared with care and shared for use.

## Benediction of the Blessed Sacrament

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- **{{ edition.title }}** · {{ edition.languageName }} — {{ edition.description }} [Read PDF]({{ edition.file | relative_url }}){:target="_blank" rel="noopener"}
{% endfor %}
