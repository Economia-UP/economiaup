---
layout: page
title: Análisis de Producción
subtitle: Skope - Observatorio Económico
description: Monitoreo del sector real de la economía y análisis de productividad.
image: '/images/skope-produccion-header.jpg'
permalink: /skope/produccion/
---

# Análisis de Producción

## Indicadores del Sector Real

<div class="indicators-grid">
  <div class="indicator-card">
    <h4>Crecimiento PIB (Anual)</h4>
    <div class="indicator-value" id="gdp-growth">--</div>
    <div class="indicator-change" id="gdp-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Producción Industrial</h4>
    <div class="indicator-value" id="industrial-production">--</div>
    <div class="indicator-change" id="industrial-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Índice de Productividad</h4>
    <div class="indicator-value" id="productivity-index">--</div>
    <div class="indicator-change" id="productivity-change">--</div>
  </div>
</div>

## Análisis Sectoriales

{% assign produccion_posts = site.posts | where: "categories", "skope" | where: "skope_section", "produccion" | sort: "date" | reverse %}
{% for post in produccion_posts limit: 5 %}
<article class="analysis-post">
  <div class="analysis-post__meta">
    <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %d, %Y" }}</time>
    {% if post.economic_sector %}
    <span class="sector-tag">{{ post.economic_sector }}</span>
    {% endif %}
  </div>
  <h3 class="analysis-post__title">
    <a href="{{ post.url }}">{{ post.title }}</a>
  </h3>
  <div class="analysis-post__excerpt">
    {{ post.excerpt }}
  </div>
</article>
{% endfor %}

## Análisis de Productividad

<div class="data-container">
  <div id="productivity-chart" class="chart-container">
    <p><em>Evolución de la productividad total de factores (datos dinámicos)</em></p>
  </div>

  <div id="sectoral-gdp-chart" class="chart-container">
    <p><em>Contribución sectorial al PIB (datos dinámicos)</em></p>
  </div>
</div>

## Sectores Clave

### Manufactura
- Análisis de la producción manufacturera
- Índices de utilización de capacidad instalada
- Exportaciones manufactureras

### Servicios
- Sector servicios y su contribución al PIB
- Productividad en servicios
- Innovación en servicios digitales

### Agricultura
- Producción agrícola y estacionalidad
- Impacto climático en la producción
- Seguridad alimentaria

## Metodología de Análisis

### Función de Producción Cobb-Douglas

Utilizamos la función de producción estándar para analizar el crecimiento:

$$Y_t = A_t K_t^\alpha L_t^{1-\alpha}$$

Donde:
- $Y_t$ es el producto agregado
- $A_t$ es la productividad total de factores
- $K_t$ es el stock de capital
- $L_t$ es el factor trabajo
- $\alpha$ es la elasticidad del producto respecto al capital

### Descomposición del Crecimiento

El crecimiento del PIB se descompone en:

$$\dot{Y} = \dot{A} + \alpha \dot{K} + (1-\alpha) \dot{L}$$

### Análisis de Ciclos Económicos

Aplicamos el filtro Hodrick-Prescott para separar tendencia y ciclo:

$$\min_{\tau} \sum_{t=1}^T (y_t - \tau_t)^2 + \lambda \sum_{t=2}^{T-1} [(\tau_{t+1} - \tau_t) - (\tau_t - \tau_{t-1})]^2$$

---

*Última actualización: {{ "now" | date: "%B %d, %Y" }}*