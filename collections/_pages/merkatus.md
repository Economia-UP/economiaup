---
layout: page
title: Merkatus
subtitle: Revista Académica de Economía
description: Merkatus es una revista académica dedicada a la publicación de investigaciones económicas de alta calidad.
image: '/images/merkatus-header.jpg'
permalink: /merkatus/
---

# Merkatus - Revista Académica de Economía

Merkatus es la revista académica de EconomiaUP, dedicada a la publicación de investigaciones económicas rigurosas y análisis de políticas públicas. Nuestra misión es contribuir al debate académico y proporcionar insights valiosos para la toma de decisiones económicas.

## Últimos Artículos

{% assign merkatus_posts = site.posts | where: "categories", "merkatus" | sort: "date" | reverse %}
{% for post in merkatus_posts limit: 6 %}
<div class="post-item">
  <div class="post-item__inner">
    {% if post.image %}
    <div class="post-item__image">
      <a href="{{ post.url }}" class="post-item__link">
        <img loading="lazy" src="{{ site.baseurl }}{{ post.image }}" alt="{{ post.title }}">
      </a>
    </div>
    {% endif %}
    <div class="post-item__content">
      <div class="post-item__meta">
        <time class="post-item__date">{{ post.date | date: "%B %d, %Y" }}</time>
      </div>
      <h3 class="post-item__title">
        <a href="{{ post.url }}" class="post-item__link">{{ post.title }}</a>
      </h3>
      <p class="post-item__excerpt">{{ post.excerpt | strip_html | truncate: 120 }}</p>
      {% if post.pdf_url %}
      <div class="post-item__links">
        <a href="{{ post.pdf_url }}" class="btn btn--primary" target="_blank">
          <i class="ion ion-ios-document"></i> Descargar PDF
        </a>
      </div>
      {% endif %}
    </div>
  </div>
</div>
{% endfor %}

## Archivo Completo

<div class="archive-link">
  <a href="/merkatus/archivo/" class="btn btn--outline">Ver Archivo Completo</a>
  <a href="/merkatus/blog/" class="btn btn--primary">Blog Merkatus</a>
</div>

## Información para Autores

Merkatus acepta artículos de investigación original en todas las áreas de la economía. Para más información sobre el proceso de envío y las pautas editoriales, consulte nuestra [guía para autores](/merkatus/guia-autores/).

---

*Merkatus utiliza MathJax para la representación de ecuaciones matemáticas. Ejemplo: $Y = C + I + G + (X - M)$*