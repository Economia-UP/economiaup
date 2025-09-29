---
layout: page
title: Recursos
subtitle: Herramientas y Datasets Económicos
description: Accede a datasets, herramientas de análisis y recursos educativos para investigación económica.
image: '/images/recursos-header.jpg'
permalink: /recursos/
---

# Recursos Económicos

Accede a nuestros datasets, herramientas de análisis y recursos educativos para la investigación económica.

## Datasets Disponibles

<div class="resources-grid">
  <div class="resource-card">
    <div class="resource-card__header">
      <h3>Indicadores Macroeconómicos</h3>
      <span class="resource-tag">CSV, JSON</span>
    </div>
    <div class="resource-card__content">
      <p>Series temporales de PIB, inflación, empleo, y otros indicadores clave.</p>
      <ul>
        <li>Frecuencia: Mensual y trimestral</li>
        <li>Período: 2000-presente</li>
        <li>Países: América Latina</li>
      </ul>
    </div>
    <div class="resource-card__footer">
      <a href="/recursos/datasets/macro/" class="btn btn--primary">Descargar</a>
      <a href="/recursos/documentacion/macro/" class="btn btn--outline">Documentación</a>
    </div>
  </div>

  <div class="resource-card">
    <div class="resource-card__header">
      <h3>Datos del Mercado Laboral</h3>
      <span class="resource-tag">CSV, JSON</span>
    </div>
    <div class="resource-card__content">
      <p>Microdatos y agregados de empleo, salarios y participación laboral.</p>
      <ul>
        <li>Encuestas de hogares</li>
        <li>Datos administrativos</li>
        <li>Análisis demográfico</li>
      </ul>
    </div>
    <div class="resource-card__footer">
      <a href="/recursos/datasets/laboral/" class="btn btn--primary">Descargar</a>
      <a href="/recursos/documentacion/laboral/" class="btn btn--outline">Documentación</a>
    </div>
  </div>

  <div class="resource-card">
    <div class="resource-card__header">
      <h3>Datos Financieros</h3>
      <span class="resource-tag">CSV, JSON</span>
    </div>
    <div class="resource-card__content">
      <p>Series de mercados financieros, tipos de cambio y variables monetarias.</p>
      <ul>
        <li>Precios de activos</li>
        <li>Tasas de interés</li>
        <li>Flujos de capital</li>
      </ul>
    </div>
    <div class="resource-card__footer">
      <a href="/recursos/datasets/financiero/" class="btn btn--primary">Descargar</a>
      <a href="/recursos/documentacion/financiero/" class="btn btn--outline">Documentación</a>
    </div>
  </div>
</div>

## Herramientas de Análisis

### Scripts de Python

```python
# Ejemplo: Análisis de series temporales
import pandas as pd
import numpy as np
from economiaup import load_dataset

# Cargar datos macroeconómicos
data = load_dataset('macro_indicators')

# Calcular crecimiento del PIB
data['gdp_growth'] = data['gdp'].pct_change(periods=4) * 100

# Análisis de estacionalidad
from statsmodels.tsa.seasonal import seasonal_decompose
decomposition = seasonal_decompose(data['gdp'], model='multiplicative')
```

### Scripts de R

```r
# Ejemplo: Modelado econométrico
library(vars)
library(economiaup)

# Cargar datos
data <- load_economiaup_data("monetary_vars")

# Modelo VAR para análisis de política monetaria
var_model <- VAR(data[, c("interest_rate", "inflation", "gdp_gap")],
                 p = 2, type = "const")

# Función impulso-respuesta
irf_results <- irf(var_model, n.ahead = 20)
plot(irf_results)
```

## APIs de Datos

### REST API

Accede a nuestros datos mediante nuestra API REST:

```bash
# Endpoint base
https://api.economiaup.com/v1/

# Ejemplo: Obtener inflación mensual
curl "https://api.economiaup.com/v1/indicators/inflation?frequency=monthly&start_date=2020-01-01"
```

### Python SDK

```python
from economiaup import EconomiaUPClient

client = EconomiaUPClient(api_key="tu_api_key")

# Obtener datos de inflación
inflation_data = client.get_indicator(
    indicator="inflation",
    country="PE",
    start_date="2020-01-01"
)
```

## Recursos Educativos

### Notebooks Interactivos

- [Introducción a la Econometría con Python]({{site.baseurl}}/recursos/notebooks/econometria-intro/)
- [Análisis de Series Temporales]({{site.baseurl}}/recursos/notebooks/series-temporales/)
- [Modelos de Equilibrio General]({{site.baseurl}}/recursos/notebooks/equilibrio-general/)

### Tutoriales

<div class="tutorials-list">
  <div class="tutorial-item">
    <h4><a href="/recursos/tutoriales/limpieza-datos/">Limpieza y Preparación de Datos Económicos</a></h4>
    <p>Técnicas para limpiar y preparar datasets económicos para análisis.</p>
    <span class="tutorial-level">Nivel: Intermedio</span>
  </div>

  <div class="tutorial-item">
    <h4><a href="/recursos/tutoriales/visualizacion/">Visualización de Datos Económicos</a></h4>
    <p>Mejores prácticas para crear gráficos efectivos con datos económicos.</p>
    <span class="tutorial-level">Nivel: Básico</span>
  </div>

  <div class="tutorial-item">
    <h4><a href="/recursos/tutoriales/modelos-tiempo/">Modelado de Series Temporales</a></h4>
    <p>Guía completa para ARIMA, VAR y modelos de cointegración.</p>
    <span class="tutorial-level">Nivel: Avanzado</span>
  </div>
</div>

## Licencias y Uso

### Licencia de Datos
- **Datos públicos**: Licencia Creative Commons CC BY 4.0
- **Datos propietarios**: Licencia comercial (contactar para términos)

### Citación Requerida

```bibtex
@misc{economiaup2024,
  title={EconomiaUP Dataset Collection},
  author={EconomiaUP Research Team},
  year={2024},
  url={https://economiaup.com/recursos/},
  note={Accessed: [fecha de acceso]}
}
```

---

## Soporte Técnico

¿Tienes preguntas sobre nuestros datasets o herramientas?

- **Email**: soporte@economiaup.com
- **Documentación**: [docs.economiaup.com](https://docs.economiaup.com)
- **GitHub**: [github.com/economiaup](https://github.com/economiaup)

---

*Los recursos se actualizan continuamente. Para notificaciones sobre nuevos datasets, suscríbete a nuestro newsletter técnico.*