# EconomiaUP - Sitio Web Jekyll

Sitio web estático para EconomiaUP utilizando el template Vonge con Jekyll.

## ✅ Configuración Completada

- ✅ **Template Vonge** configurado y funcional
- ✅ **MathJax** integrado para ecuaciones LaTeX
- ✅ **Secciones personalizadas**: Merkatus, Skope, Recursos, Investigación
- ✅ **Componentes Bookshop** funcionando correctamente
- ✅ **Scripts de ejecución** que evitan problemas de Ruby

## 🚀 Ejecutar el Sitio Web

### Opción Recomendada (Script Limpio)
```bash
cd "/home/jadrk040507/Insync/jadrk040507@gmail.com/Google Drive/economiaup"
./clean-serve.sh
```

### Opción Alternativa (Script Directo)
```bash
cd "/home/jadrk040507/Insync/jadrk040507@gmail.com/Google Drive/economiaup"
./direct-serve.sh
```

### Ver el Sitio
Una vez ejecutado, visita: **http://127.0.0.1:4000**

## 📁 Estructura del Sitio

### Secciones Principales
- **Home** (`/`) - Página principal
- **Recursos** (`/recursos/`) - Datasets y herramientas
- **Skope** (`/skope/`) - Observatorio económico
  - Análisis Monetario (`/skope/monetario/`)
  - Análisis de Producción (`/skope/produccion/`)
  - Análisis Laboral (`/skope/laboral/`)
  - Blog (`/skope/blog/`)
- **Merkatus** (`/merkatus/`) - Revista académica
- **Investigación** (`/investigacion/`) - Proyectos académicos

### Archivos Clave
- `_config.yml` - Configuración principal
- `_data/navigation.yml` - Menú del sitio
- `_data/general_settings.yml` - Configuración general
- `collections/_pages/` - Páginas principales
- `_layouts/` - Plantillas HTML
- `_includes/` - Componentes reutilizables

## 🧮 MathJax Funcionando

El sitio incluye soporte completo para LaTeX. Ejemplos:

**Inline:** `$Y = C + I + G + (X - M)$`

**Display:**
```latex
$$\ln(GDP_t) = \alpha + \beta \ln(K_t) + \gamma \ln(L_t) + \epsilon_t$$
```

## 🔧 Troubleshooting

### Si hay problemas con Ruby:
El sitio incluye scripts especiales (`clean-serve.sh` y `direct-serve.sh`) que evitan problemas comunes de configuración de Ruby.

### Si faltan componentes:
Asegúrate de que el directorio `component-library` exista en el nivel superior.

### Para desarrollo:
- Edita archivos en `collections/_pages/` para modificar contenido
- Modifica `_data/navigation.yml` para cambiar el menú
- Los cambios se reflejan automáticamente con LiveReload

## 📝 Próximos Pasos

1. **Personalizar diseño**: Editar estilos CSS en `assets/`
2. **Agregar contenido**: Crear posts en `collections/_posts/`
3. **Configurar dominio**: Para producción en GitHub Pages
4. **Optimizar imágenes**: Agregar imágenes en `images/`

---

**✅ Estado**: Completamente funcional y listo para uso