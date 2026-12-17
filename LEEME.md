# De cero a código: blog de datos en Quarto

Blog con portada, catálogo de **dashboards**, **artículos** y página **Sobre el proyecto**.
Trae modo claro/oscuro (botón en la barra superior), paleta azul y componentes para indicadores,
dashboards incrustados, notas metodológicas y tablas.

## 1. Instalar (una sola vez)

1. **Quarto:** https://quarto.org/docs/get-started/
2. **Git** y una cuenta en **GitHub**.
3. **R:** `install.packages(c("ggplot2", "knitr", "rmarkdown"))`
4. **Python:** `pip install -r requirements.txt`

Para editar puedes usar RStudio, Positron o VS Code con la extensión de Quarto.

## 2. Verlo en tu computador

En una terminal, dentro de esta carpeta:

```bash
quarto preview
```

Se abre el sitio en el navegador y se actualiza solo cada vez que guardas un archivo.

## 3. Personalizar lo básico

En `_quarto.yml` cambia:

- `title`: el nombre del blog.
- `site-url`: la dirección final, por ejemplo `https://tu-usuario.github.io/tu-repositorio/`.
- `href: https://github.com/TU-USUARIO`: tu perfil de GitHub.

Luego edita `index.qmd` (texto de portada) y `sobre.qmd`.

## 4. Publicar gratis en GitHub Pages

1. Crea un repositorio **público** en GitHub (por ejemplo `blog`).
2. En la carpeta del blog:

   ```bash
   git init
   git add .
   git commit -m "Primera versión del blog"
   git branch -M main
   git remote add origin https://github.com/TU-USUARIO/blog.git
   git push -u origin main
   quarto publish gh-pages
   ```

3. En GitHub, ve a **Settings → Pages** y confirma que la fuente sea la rama **gh-pages**.
   En un par de minutos el sitio queda en `https://TU-USUARIO.github.io/blog/`.

**Cada vez que publiques algo nuevo:**

```bash
git add .
git commit -m "Nuevo artículo"
git push
quarto publish gh-pages
```

> La carpeta `_freeze/` guarda los resultados de tu código. Súbela siempre a GitHub:
> así el sitio no necesita volver a ejecutar R ni Python para publicarse.

## 5. Escribir un artículo nuevo

Copia una carpeta de `posts/` (la de R o la de Python), cámbiale el nombre
(por ejemplo `posts/2027-01-15-mi-tema/`) y edita su `index.qmd`:

```yaml
---
title: "Título del artículo"
description: "Frase que aparece en la tarjeta del listado."
date: 2027-01-15
categories: [Educación, R]
image: miniatura.png     # opcional: si no hay, se usa el primer gráfico
---
```

## 6. Agregar un dashboard

Copia `dashboards/mercado-laboral/` y en su `index.qmd` cambia el enlace:

```markdown
{{< dashboard url="ENLACE-PARA-INSERTAR" alto="760" titulo="Nombre del panel" >}}
```

- **Looker Studio:** Archivo → Insertar informe → activar → copiar la *URL de inserción*.
- **Power BI:** Archivo → Insertar informe → Publicar en la web (público) → copiar el enlace.
- **Versión oscura (opcional):** si haces una copia del panel con colores oscuros, agrega
  `url-oscuro="ENLACE-DE-LA-VERSION-OSCURA"` y se cargará sola cuando el lector active el modo oscuro.

También puedes construir el dashboard **directamente en Python o R con Quarto**:
mira `dashboards/inflacion-quarto/index.qmd`.

## 7. Componentes disponibles

**Fila de indicadores**

```markdown
::: {.kpi-fila}
{{< kpi valor="8,7%" etiqueta="Tasa de desempleo" variacion="▼ 0,3 pp" tono="positivo" >}}

{{< kpi valor="4,2%" etiqueta="Inflación anual" variacion="▲ 0,4 pp" tono="negativo" >}}
:::
```

`tono` puede ser `positivo` (verde), `negativo` (rojo) o no ponerse (gris).
Deja una línea en blanco entre indicadores.

**Nota metodológica, resumen y fuente**

```markdown
::: {.nota-metodologica}
- **Fuente:** ...
:::

::: {.resumen}
- Hallazgo principal...
:::

[Fuente: INE, 2025.]{.fuente}
```

**Tabla con estilo académico:** en el chunk que genera la tabla, agrega `#| classes: tabla-academica`.

## 8. Gráficos con la paleta del blog

**R (ggplot2)**

```r
source("utilidades/tema_indice.R")
ggplot(datos, aes(x, y, fill = grupo)) + geom_col() +
  scale_fill_indice() + theme_indice()
```

Para que el gráfico cambie con el modo claro/oscuro, agrega `#| renderings: [light, dark]` al chunk
y dibújalo dos veces: con `theme_indice("claro")` y con `theme_indice("oscuro")`
(ejemplo en `posts/2026-12-10-matricula-r/`).

**Python (plotly)**

```python
from utilidades.tema_indice import usar_plotly
usar_plotly()
```

Los gráficos de plotly cambian de colores solos con el modo claro/oscuro.

**Paleta**

| Uso | Colores |
|---|---|
| Categorías | `#1E4E8C` `#4A90D9` `#9CC3EB` `#E39B2D` `#2E9C8F` `#7A8799` |
| Secuencial (mapas de calor) | `#EAF2FB` `#BFD7F2` `#7FAEE3` `#3B7DD0` `#1E4E8C` `#0E2A52` |
| Divergente | `#C27C0E` `#E8C27A` `#E8ECF2` `#7FAEE3` `#1E4E8C` |

Usa el ámbar solo para destacar el dato importante; el resto en azules.

## 9. Cambiar el diseño

- Colores del modo claro: `estilos/indice-claro.scss`
- Colores del modo oscuro: `estilos/indice-oscuro.scss`
- Componentes (indicadores, notas, tarjetas): `estilos/componentes.css`
