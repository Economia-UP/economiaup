---
layout: page
title: Investigación
subtitle: Proyectos y Colaboraciones Académicas
description: Conoce nuestros proyectos de investigación, colaboraciones académicas y metodologías de análisis económico.
image: '/images/investigacion-header.jpg'
permalink: /investigacion/
---

# Investigación Económica

Conoce nuestros proyectos de investigación, colaboraciones académicas y las metodologías que desarrollamos para el análisis económico.

## Líneas de Investigación Actuales

<div class="research-areas">
  <div class="research-area">
    <div class="research-area__header">
      <h3>Macroeconomía y Política Fiscal</h3>
      <span class="status-badge active">Activo</span>
    </div>
    <div class="research-area__content">
      <p>Análisis de efectos de política fiscal en economías emergentes y evaluación de sostenibilidad de deuda pública.</p>
      <div class="research-details">
        <div class="detail-item">
          <strong>Investigador Principal:</strong> Dr. María González
        </div>
        <div class="detail-item">
          <strong>Colaboradores:</strong> Universidad Nacional, BCRP
        </div>
        <div class="detail-item">
          <strong>Duración:</strong> 2023-2025
        </div>
      </div>
      <div class="research-outputs">
        <a href="/investigacion/proyectos/politica-fiscal/" class="btn btn--outline">Ver Proyecto</a>
        <a href="/investigacion/papers/fiscal-multipliers-2024.pdf" class="btn btn--primary">Working Paper</a>
      </div>
    </div>
  </div>

  <div class="research-area">
    <div class="research-area__header">
      <h3>Mercados Laborales y Desigualdad</h3>
      <span class="status-badge active">Activo</span>
    </div>
    <div class="research-area__content">
      <p>Estudio de dinámicas del mercado laboral, brecha de género y efectos de políticas de empleo.</p>
      <div class="research-details">
        <div class="detail-item">
          <strong>Investigadora Principal:</strong> Dra. Ana Rodríguez
        </div>
        <div class="detail-item">
          <strong>Colaboradores:</strong> BID, CEDLAS
        </div>
        <div class="detail-item">
          <strong>Duración:</strong> 2024-2026
        </div>
      </div>
      <div class="research-outputs">
        <a href="/investigacion/proyectos/mercado-laboral/" class="btn btn--outline">Ver Proyecto</a>
        <a href="/investigacion/papers/gender-gap-2024.pdf" class="btn btn--primary">Working Paper</a>
      </div>
    </div>
  </div>

  <div class="research-area">
    <div class="research-area__header">
      <h3>Econometría Aplicada y Big Data</h3>
      <span class="status-badge planning">En Planificación</span>
    </div>
    <div class="research-area__content">
      <p>Desarrollo de metodologías econométricas para análisis de big data y machine learning en economía.</p>
      <div class="research-details">
        <div class="detail-item">
          <strong>Investigador Principal:</strong> Dr. Carlos Mendoza
        </div>
        <div class="detail-item">
          <strong>Colaboradores:</strong> MIT, Universidad de Chile
        </div>
        <div class="detail-item">
          <strong>Inicio Previsto:</strong> 2025
        </div>
      </div>
      <div class="research-outputs">
        <a href="/investigacion/proyectos/big-data-econ/" class="btn btn--outline">Ver Propuesta</a>
      </div>
    </div>
  </div>
</div>

## Publicaciones Recientes

### Working Papers

{% assign research_papers = site.posts | where: "categories", "research" | where: "paper_type", "working" | sort: "date" | reverse %}
{% for paper in research_papers limit: 5 %}
<div class="paper-item">
  <div class="paper-meta">
    <span class="paper-number">{{ paper.paper_number }}</span>
    <time datetime="{{ paper.date | date_to_xmlschema }}">{{ paper.date | date: "%B %Y" }}</time>
  </div>
  <h4 class="paper-title">
    <a href="{{ paper.url }}">{{ paper.title }}</a>
  </h4>
  <div class="paper-authors">
    {% for author in paper.authors %}
      {{ author }}{% unless forloop.last %}, {% endunless %}
    {% endfor %}
  </div>
  <div class="paper-abstract">
    {{ paper.excerpt | strip_html | truncate: 200 }}
  </div>
  <div class="paper-links">
    {% if paper.pdf_url %}
    <a href="{{ paper.pdf_url }}" class="paper-link">📄 PDF</a>
    {% endif %}
    {% if paper.data_url %}
    <a href="{{ paper.data_url }}" class="paper-link">📊 Datos</a>
    {% endif %}
    {% if paper.code_url %}
    <a href="{{ paper.code_url }}" class="paper-link">💻 Código</a>
    {% endif %}
  </div>
</div>
{% endfor %}

### Artículos Publicados

{% assign published_papers = site.posts | where: "categories", "research" | where: "paper_type", "published" | sort: "date" | reverse %}
{% for paper in published_papers limit: 3 %}
<div class="paper-item published">
  <div class="paper-meta">
    <span class="journal-name">{{ paper.journal }}</span>
    <time datetime="{{ paper.date | date_to_xmlschema }}">{{ paper.date | date: "%Y" }}</time>
  </div>
  <h4 class="paper-title">
    <a href="{{ paper.url }}">{{ paper.title }}</a>
  </h4>
  <div class="paper-authors">
    {% for author in paper.authors %}
      {{ author }}{% unless forloop.last %}, {% endunless %}
    {% endfor %}
  </div>
  <div class="paper-citation">
    <strong>{{ paper.journal }}</strong>, Vol. {{ paper.volume }}{% if paper.issue %}, No. {{ paper.issue }}{% endif %}, pp. {{ paper.pages }}
  </div>
  {% if paper.doi %}
  <div class="paper-doi">
    DOI: <a href="https://doi.org/{{ paper.doi }}">{{ paper.doi }}</a>
  </div>
  {% endif %}
</div>
{% endfor %}

## Metodologías y Herramientas

### Modelado Econométrico

Desarrollamos y aplicamos modelos econométricos avanzados:

- **Modelos VAR estructurales**: Para análisis de política económica
- **Modelos DSGE**: Para simulación de políticas macroeconómicas
- **Modelos de panel dinámico**: Para análisis microeconómico
- **Machine Learning**: Para predicción y clasificación económica

### Ejemplo: Modelo DSGE Básico

El modelo de equilibrio general dinámico estocástico incluye:

**Función de utilidad del hogar representativo:**
$$U_t = E_t \sum_{s=0}^{\infty} \beta^s \left[ \frac{C_{t+s}^{1-\sigma}}{1-\sigma} - \frac{L_{t+s}^{1+\varphi}}{1+\varphi} \right]$$

**Función de producción:**
$$Y_t = A_t K_t^\alpha L_t^{1-\alpha}$$

**Regla de política monetaria:**
$$R_t = \rho R_{t-1} + (1-\rho)[\phi_\pi \pi_t + \phi_y \hat{Y}_t] + \epsilon_t^R$$

### Infraestructura Computacional

- **Lenguajes**: Python, R, Julia, MATLAB
- **Frameworks**: TensorFlow, PyTorch, Stan
- **Clusters**: Acceso a computación de alto rendimiento
- **Reproducibilidad**: Control de versiones con Git, containers Docker

## Colaboraciones Institucionales

### Académicas
- Massachusetts Institute of Technology (MIT)
- London School of Economics (LSE)
- Universidad de Chile
- Universidad Nacional de Colombia

### Organizaciones Internacionales
- Banco Interamericano de Desarrollo (BID)
- Comisión Económica para América Latina (CEPAL)
- Centro de Estudios Distributivos, Laborales y Sociales (CEDLAS)

### Instituciones Nacionales
- Banco Central de Reserva del Perú (BCRP)
- Instituto Nacional de Estadística e Informática (INEI)
- Ministerio de Economía y Finanzas (MEF)

## Oportunidades de Investigación

### Para Estudiantes de Posgrado

- **Tesis de maestría**: Asesoría en metodología y acceso a datos
- **Prácticas de investigación**: Participación en proyectos activos
- **Presentaciones**: Seminarios internos y conferencias

### Para Investigadores Visitantes

- **Estancias cortas**: 1-3 meses
- **Colaboraciones**: Proyectos conjuntos de investigación
- **Acceso a recursos**: Datos propietarios y infraestructura computacional

### Convocatorias Abiertas

{% assign open_calls = site.posts | where: "categories", "research" | where: "post_type", "call" | where: "status", "open" %}
{% for call in open_calls %}
<div class="call-item">
  <h4>{{ call.title }}</h4>
  <div class="call-meta">
    <span class="call-type">{{ call.call_type }}</span>
    <span class="deadline">Fecha límite: {{ call.deadline | date: "%B %d, %Y" }}</span>
  </div>
  <p>{{ call.excerpt | strip_html }}</p>
  <a href="{{ call.url }}" class="btn btn--primary">Ver Convocatoria</a>
</div>
{% endfor %}

## Contacto para Colaboración

**Coordinación de Investigación**
- Email: investigacion@economiaup.com
- Teléfono: +51 1 234-5678

**Propuestas de Colaboración**
Envía tu propuesta de investigación incluyendo:
- Resumen ejecutivo (máx. 500 palabras)
- Metodología propuesta
- Cronograma y presupuesto
- CV de los investigadores

---

*La investigación en EconomiaUP se guía por principios de rigor científico, relevancia política y acceso abierto al conocimiento.*