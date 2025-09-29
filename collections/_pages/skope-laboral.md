---
layout: page
title: Análisis Laboral
subtitle: Skope - Observatorio Económico
description: Estudios del mercado laboral, empleo y condiciones de trabajo.
image: '/images/skope-laboral-header.jpg'
permalink: /skope/laboral/
---

# Análisis Laboral

## Indicadores del Mercado Laboral

<div class="indicators-grid">
  <div class="indicator-card">
    <h4>Tasa de Desempleo</h4>
    <div class="indicator-value" id="unemployment-rate">--</div>
    <div class="indicator-change" id="unemployment-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Tasa de Participación</h4>
    <div class="indicator-value" id="participation-rate">--</div>
    <div class="indicator-change" id="participation-change">--</div>
  </div>

  <div class="indicator-card">
    <h4>Crecimiento Salarial</h4>
    <div class="indicator-value" id="wage-growth">--</div>
    <div class="indicator-change" id="wage-change">--</div>
  </div>
</div>

## Análisis del Empleo

{% assign laboral_posts = site.posts | where: "categories", "skope" | where: "skope_section", "laboral" | sort: "date" | reverse %}
{% for post in laboral_posts limit: 5 %}
<article class="analysis-post">
  <div class="analysis-post__meta">
    <time datetime="{{ post.date | date_to_xmlschema }}">{{ post.date | date: "%B %d, %Y" }}</time>
    {% if post.labor_category %}
    <span class="labor-tag">{{ post.labor_category }}</span>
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

## Visualizaciones del Mercado Laboral

<div class="data-container">
  <div id="unemployment-trend-chart" class="chart-container">
    <p><em>Evolución de la tasa de desempleo (datos dinámicos)</em></p>
  </div>

  <div id="employment-sectors-chart" class="chart-container">
    <p><em>Distribución del empleo por sectores (datos dinámicos)</em></p>
  </div>

  <div id="wage-dynamics-chart" class="chart-container">
    <p><em>Dinámicas salariales por sector (datos dinámicos)</em></p>
  </div>
</div>

## Análisis Demográfico

### Empleo por Grupos de Edad
- Jóvenes (15-24 años)
- Adultos (25-54 años)
- Mayores (55+ años)

### Empleo por Nivel Educativo
- Educación básica
- Educación media
- Educación superior

### Brechas de Género
- Participación laboral femenina
- Brecha salarial de género
- Segregación ocupacional

## Modelado Econométrico

### Curva de Beveridge

Relación entre vacantes y desempleo:

$$v_t = \alpha - \beta u_t + \epsilon_t$$

Donde $v_t$ son las vacantes y $u_t$ es la tasa de desempleo.

### Ecuación de Salarios

Modelo de negociación salarial:

$$w_t = \beta_0 + \beta_1 p_t + \beta_2 u_t + \beta_3 \pi_t^e + \epsilon_t$$

Donde:
- $w_t$ es el crecimiento salarial
- $p_t$ es la productividad
- $u_t$ es la tasa de desempleo
- $\pi_t^e$ es la inflación esperada

### Función de Matching

Función que relaciona contrataciones con desempleados y vacantes:

$$m_t = A u_t^\alpha v_t^{1-\alpha}$$

### Ley de Okun

Relación entre desempleo y producto:

$$u_t - u_{t-1} = -\gamma(y_t - y_{t-1} - \bar{g})$$

Donde $\bar{g}$ es la tasa de crecimiento tendencial del PIB.

## Políticas de Empleo

### Instrumentos Activos
- Programas de capacitación
- Subsidios al empleo
- Intermediación laboral

### Instrumentos Pasivos
- Seguro de desempleo
- Pensiones de invalidez
- Programas de asistencia social

---

*Última actualización: {{ "now" | date: "%B %d, %Y" }}*