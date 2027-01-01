---
title: Bibliotheca Liturgica
---

# Bibliotheca Liturgica

A growing collection of liturgical books and sacred texts, prepared with care and shared for use.

## Available texts

{% assign editions = site.documents | sort: 'order' %}
{% for edition in editions %}
- **{{ edition.title }}** · {{ edition.languageName }} — [Read PDF]({{ edition.file }})
{% endfor %}
