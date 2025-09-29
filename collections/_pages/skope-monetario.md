---
layout: page
title: Análisis Monetario
subtitle: Skope - Observatorio Económico
description: Análisis de política monetaria, inflación y variables financieras.
image: '/images/skope-monetario-header.jpg'
permalink: /skope/monetario/
---

# Análisis Monetario

## Indicadores Clave

<div class="indicators-grid">
  <div class="indicator-card">
    <h4>Tasa de Política Monetaria</h4>
    <div class="indicator-value" id="policy-rate">--</div>
    <div class="indicator-change" id="policy-rate-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Inflación Anual</h4>
    <div class="indicator-value" id="inflation-rate">--</div>
    <div class="indicator-change" id="inflation-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Tipo de Cambio</h4>
    <div class="indicator-value" id="exchange-rate">--</div>
    <div class="indicator-change" id="exchange-change">--</div>
  </div>
</div>

## Análisis Recientes

{% assign monetario_posts = site.posts | where: "categories", "skope" | where: "skope_section", "monetario" | sort: "date" | reverse %}
{% for post in monetario_posts limit: 5 %}
<article class="analysis-post">
  <div class="analysis-post__meta">
    <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %d, %Y" }}</time>
  </div>
  <h3 class="analysis-post__title">
    <a href="{{ post.url }}">{{ post.title }}</a>
  </h3>
  <div class="analysis-post__excerpt">
    {{ post.excerpt }}
  </div>
  {% if post.data_source %}
  <div class="analysis-post__source">
    <strong>Fuente de datos:</strong> {{ post.data_source }}
  </div>
  {% endif %}
</article>
{% endfor %}

## Visualizaciones Interactivas

<div class="data-container">
  <div id="inflation-chart" class="chart-container">
    <!-- Aquí se cargarían gráficos interactivos con datos de inflación -->
    <p><em>Gráfico de evolución de la inflación (datos dinámicos)</em></p>
  </div>

  <div id="monetary-policy-chart" class="chart-container">
    <!-- Gráfico de política monetaria -->
    <p><em>Evolución de la tasa de política monetaria (datos dinámicos)</em></p>
  </div>
</div>

## Metodología

Nuestro análisis monetario se basa en:

- **Modelos econométricos**: Utilizamos modelos VAR para analizar la transmisión de la política monetaria
- **Teoría económica**: Fundamentamos nuestros análisis en la teoría monetaria moderna
- **Datos en tiempo real**: Actualizamos nuestros indicadores con la frecuencia más alta disponible

### Modelo de Referencia

El modelo base para el análisis de política monetaria sigue la regla de Taylor modificada:

$$i_t = r^* + \pi_t + \phi_\pi(\pi_t - \pi^*) + \phi_y(y_t - y^*)$$

Donde:
- $i_t$ es la tasa de interés nominal
- $r^*$ es la tasa real natural
- $\pi_t$ es la inflación observada
- $\pi^*$ es la meta de inflación
- $y_t - y^*$ es la brecha del producto

---

*Última actualización: {{ "now" | date: "%B %d, %Y" }}*