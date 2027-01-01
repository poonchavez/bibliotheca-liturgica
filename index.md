---
layout: default
title: Home
---

<section class="intro" aria-labelledby="page-title">
  <p class="eyebrow">A digital collection</p>
  <h1 id="page-title">Liturgical books and sacred texts</h1>
  <p class="lede">A growing collection of editions prepared with care and shared for use.</p>
</section>

<section class="library" aria-labelledby="library-title">
  <div class="section-heading">
    <div>
      <p class="eyebrow">The library</p>
      <h2 id="library-title">Benediction of the Blessed Sacrament</h2>
    </div>
    {% assign editions = site.documents | sort: 'order' %}
    <span class="count">{{ editions.size }} editions</span>
  </div>
  <ul class="edition-list">
    {% for edition in editions %}
    <li class="edition">
      <div class="edition-info">
        <p class="edition-language">{{ edition.languageName }}</p>
        <h3>{{ edition.title }}</h3>
        <p class="edition-description">{{ edition.description }}</p>
      </div>
      <a class="download" href="{{ edition.file | relative_url }}" aria-label="Read {{ edition.languageName }} PDF">
        Read PDF <span aria-hidden="true">↗</span>
      </a>
    </li>
    {% endfor %}
  </ul>
</section>
