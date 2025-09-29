---
layout: page
title: Skope
subtitle: Observatorio Económico
description: Skope es nuestro observatorio económico que monitorea y analiza indicadores clave de la economía.
image: '/images/skope-header.jpg'
permalink: /skope/
---

# Skope - Observatorio Económico

Skope es el observatorio económico de EconomiaUP, dedicado al análisis continuo de indicadores económicos clave. Nuestro objetivo es proporcionar insights basados en datos para entender las tendencias económicas actuales.

## Áreas de Análisis

<div class="skope-sections">
  <div class="skope-section">
    <div class="skope-section__header">
      <h3><a href="/skope/monetario/">Análisis Monetario</a></h3>
    </div>
    <div class="skope-section__content">
      <p>Seguimiento de política monetaria, inflación, tipos de cambio y variables financieras.</p>
      <ul>
        <li>Tasas de interés y política del banco central</li>
        <li>Indicadores de inflación</li>
        <li>Análisis del mercado cambiario</li>
        <li>Agregados monetarios</li>
      </ul>
    </div>
  </div>

  <div class="skope-section">
    <div class="skope-section__header">
      <h3><a href="/skope/produccion/">Análisis de Producción</a></h3>
    </div>
    <div class="skope-section__content">
      <p>Monitoreo del sector real de la economía y análisis de productividad.</p>
      <ul>
        <li>PIB y crecimiento económico</li>
        <li>Producción industrial</li>
        <li>Análisis sectorial</li>
        <li>Indicadores de productividad</li>
      </ul>
    </div>
  </div>

  <div class="skope-section">
    <div class="skope-section__header">
      <h3><a href="/skope/laboral/">Análisis Laboral</a></h3>
    </div>
    <div class="skope-section__content">
      <p>Estudios del mercado laboral, empleo y condiciones de trabajo.</p>
      <ul>
        <li>Tasas de desempleo y empleo</li>
        <li>Salarios y condiciones laborales</li>
        <li>Análisis demográfico del empleo</li>
        <li>Políticas de empleo</li>
      </ul>
    </div>
  </div>
</div>

## Últimos Análisis

{% assign skope_posts = site.posts | where: "categories", "skope" | sort: "date" | reverse %}
{% for post in skope_posts limit: 3 %}
<div class="analysis-item">
  <div class="analysis-item__content">
    <div class="analysis-item__meta">
      <span class="analysis-item__category">{{ post.skope_section | capitalize }}</span>
      <time class="analysis-item__date">{{ post.date | date: "%B %d, %Y" }}</time>
    </div>
    <h4 class="analysis-item__title">
      <a href="{{ post.url }}">{{ post.title }}</a>
    </h4>
    <p class="analysis-item__excerpt">{{ post.excerpt | strip_html | truncate: 100 }}</p>
  </div>
</div>
{% endfor %}

## Blog de Skope

Mantente al día con nuestros [últimos comunicados y análisis](/skope/blog/) del observatorio.

---

*Los análisis de Skope integran métodos econométricos avanzados. Ejemplo de modelo: $\ln(GDP_t) = \alpha + \beta \ln(K_t) + \gamma \ln(L_t) + \epsilon_t$*