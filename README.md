<div align="center">

# Análisis Socioeconómico de los Hogares de Junín, 2025

### Análisis exploratorio de datos económicos mediante RStudio

**Universidad Nacional del Centro del Perú**  
**Facultad de Economía**

Evaluación Final de Ofimática — Módulo IV

![R](https://img.shields.io/badge/R-Programación-276DC3?style=for-the-badge&logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/RStudio-IDE-75AADB?style=for-the-badge&logo=rstudioide&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-Visualización-8B1538?style=for-the-badge)
![ENAHO](https://img.shields.io/badge/ENAHO-2025-B22222?style=for-the-badge)
![INEI](https://img.shields.io/badge/Fuente-INEI-D4A017?style=for-the-badge)
![GitHub](https://img.shields.io/badge/GitHub-Repositorio-181717?style=for-the-badge&logo=github)

---

**Integrantes**

Adauto Cuarez Valery Jadyra  
Taipe Matamoros Alvin Augusto  
Valero Taipe Victor Manuel

**2026**

---

[Descripción](#1-descripción-del-proyecto) ·
[Objetivos](#2-objetivos) ·
[Datos](#3-fuente-de-datos) ·
[Metodología](#4-metodología-y-flujo-de-trabajo) ·
[Programación](#5-aplicación-de-conocimientos-de-rstudio) ·
[Resultados](#7-principales-resultados) ·
[Gráficos](#8-análisis-exploratorio-y-visualizaciones) ·
[Priorización](#9-priorización-del-problema-económico) ·
[Ejecución](#13-instrucciones-para-reproducir-el-proyecto)

</div>

---

## El proyecto en cifras

<div align="center">

| Registros analizados | Provincias | Gráficos elaborados |
|:---:|:---:|:---:|
| **3 662** | **9** | **7** |
| **Ingreso per cápita promedio** | **Mediana del ingreso** | **Correlación ingreso-gasto** |
| **S/ 12 774** | **S/ 10 435** | **0,722** |

*Los ingresos corresponden a valores anuales. Los resultados son descriptivos y no ponderados.*

</div>

> **Hallazgo central:** el segmento en pobreza extrema presenta un ingreso per cápita anual promedio de S/ 3 044, aproximadamente un 77,9 % inferior al registrado en el segmento no pobre.

### Accesos rápidos

| Recurso | Acceso |
|---|---|
| Código completo en R | [EDA_JUNIN_2025.R](scripts/EDA_JUNIN_2025.R) |
| Base de datos de empleo e ingresos | [Módulo 500](data/Enaho01a-2025-500.sav) |
| Base de datos socioeconómica | [Sumaria 2025](data/Sumaria-2025.sav) |
| Resultados por condición de pobreza | [Tabla CSV](data/tabla_pobreza_2025.csv) |
| Resultados por provincia | [Tabla CSV](data/tabla_provincias_junin_2025.csv) |
| Visualizaciones | [Carpeta figures](figures/) |
| Collage de resultados | [Ver collage completo](figures/collage_7_graficos_junin_2025.png) |

---

## 1. Descripción del proyecto

El proyecto desarrolla un análisis exploratorio de datos
(Exploratory Data Analysis, EDA) sobre las características
socioeconómicas de los hogares del departamento de Junín,
utilizando los microdatos de la Encuesta Nacional de Hogares
(ENAHO) correspondiente al año 2025.

El trabajo integra herramientas de programación, procesamiento
estadístico y visualización de datos en RStudio con conocimientos
económicos relacionados con la distribución del ingreso, el gasto,
la pobreza y las diferencias territoriales.

Se examinan los ingresos y gastos per cápita, el tamaño del hogar,
la condición de pobreza, el sexo de las personas registradas y
la ubicación geográfica dentro de las nueve provincias de Junín.

### Problema económico

Las diferencias en los ingresos y gastos de los hogares reflejan
distintos niveles de capacidad económica y posibilidades de consumo.
Sin embargo, los indicadores agregados pueden ocultar situaciones
de vulnerabilidad entre determinados segmentos de la población.

El análisis busca identificar estas diferencias y reconocer los
grupos que presentan mayores restricciones económicas.

### Pregunta orientadora

¿Qué características socioeconómicas permiten identificar los
segmentos de mayor vulnerabilidad económica en Junín durante 2025?

### Relevancia económica

El ingreso y el gasto constituyen indicadores importantes para
examinar las condiciones de vida y la capacidad de consumo de los
hogares.

Su análisis conjunto con la condición de pobreza, el tamaño familiar
y la ubicación geográfica permite explorar diferencias económicas
que pueden orientar investigaciones posteriores y contribuir a la
discusión sobre la focalización de las políticas sociales.

El proyecto también demuestra la utilidad de RStudio como herramienta
para transformar microdatos económicos en información organizada,
interpretable y reproducible.

---

## 2. Objetivos

### Objetivo general

Analizar descriptivamente las características socioeconómicas
de los hogares de Junín durante el año 2025, mediante herramientas
de procesamiento y visualización de datos en RStudio, identificando
segmentos en situación de vulnerabilidad económica.

### Objetivos específicos

- Examinar la distribución del ingreso per cápita.
- Analizar la relación entre el ingreso y el gasto per cápita.
- Comparar los ingresos según el tamaño del hogar.
- Identificar y priorizar el segmento de mayor vulnerabilidad
  económica según su condición de pobreza.
- Explorar las diferencias económicas según el sexo de las
  personas registradas y su condición de pobreza.
- Identificar diferencias territoriales entre las provincias
  de Junín.
- Aplicar funciones de programación, transformación estadística
  y visualización de datos mediante RStudio.

---

## 3. Fuente de datos

La información utilizada procede de fuentes públicas oficiales.

### Encuesta Nacional de Hogares — ENAHO 2025

**Institución:** Instituto Nacional de Estadística e Informática
(INEI).

| Módulo | Contenido | Archivo original |
|---|---|---|
| Módulo 500 (5) | Empleo e ingresos | Enaho01a-2025-500.sav |
| Módulo 34 | Sumaria: información socioeconómica del hogar | Sumaria-2025.sav |

**Fuente oficial:**  
[Portal de Microdatos del INEI](https://proyectos.inei.gob.pe/microdatos/)

### Información geográfica

Para la elaboración del mapa coroplético se utilizaron los límites
administrativos de las provincias del Perú proporcionados por GADM.

Los datos geográficos fueron obtenidos mediante el paquete `geodata`,
utilizando el nivel administrativo 2 correspondiente a provincias.

**Fuente cartográfica:** [GADM](https://gadm.org/).

### Características del análisis

| Característica | Descripción |
|---|---|
| Periodo | 2025 |
| Cobertura geográfica | Departamento de Junín |
| Código departamental | 12 |
| Registros analizados | 3 662 |
| Provincias consideradas | 9 |
| Tipo de análisis | Descriptivo y exploratorio |
| Formato de las bases originales | SPSS (.sav) |
| Formato de las tablas generadas | CSV |
| Formato de las visualizaciones | PNG |
| Software | RStudio |

La integración de los módulos conserva observaciones individuales
asociadas a características del hogar. Por ello, los 3 662 registros
analizados no equivalen a 3 662 hogares únicos.

---

## 4. Metodología y flujo de trabajo

El análisis se desarrolla mediante técnicas de estadística descriptiva,
programación en R y visualización de datos.

### Flujo general del procesamiento

```mermaid
flowchart TD
    A["ENAHO 2025<br/>Módulo 500"] --> C["Importación de archivos SAV"]
    B["ENAHO 2025<br/>Sumaria"] --> C
    C --> D["Identificación de variables"]
    D --> E["Construcción del ID del hogar"]
    E --> F["Integración mediante left_join"]
    F --> G["Filtro geográfico: Junín"]
    G --> H["Selección y transformación de variables"]
    H --> I["Estadísticas descriptivas"]
    I --> J["Análisis univariado"]
    I --> K["Análisis bivariado"]
    J --> L["Identificación y priorización del problema"]
    K --> L
    L --> M["Pobreza extrema"]
    M --> N["Comparaciones demográficas y territoriales"]
    N --> O["Interpretación económica"]
    O --> P["Exportación de tablas CSV y gráficos PNG"]

    classDef fuente fill:#D4A017,stroke:#997000,color:#FFFFFF
    classDef proceso fill:#F8EEEE,stroke:#9B1C31,color:#3B1018
    classDef prioridad fill:#8B1538,stroke:#650D25,color:#FFFFFF
    classDef resultado fill:#243447,stroke:#172330,color:#FFFFFF

    class A,B fuente
    class C,D,E,F,G,H,I,J,K proceso
    class L,M prioridad
    class N,O,P resultado
```

### Organización del código

El script principal está dividido en once secciones numeradas
y comentadas, lo que facilita su lectura, ejecución y explicación.

| Sección | Procedimiento |
|---:|---|
| 1 | Configuración inicial y carga de paquetes. |
| 2 | Importación de las bases ENAHO 2025. |
| 3 | Identificación de variables clave. |
| 4 | Construcción del identificador del hogar. |
| 5 | Integración de las bases de datos. |
| 6 | Filtrado de observaciones de Junín. |
| 7 | Selección de variables para el análisis. |
| 8 | Construcción de variables derivadas. |
| 9 | Estadísticas descriptivas y tablas CSV. |
| 10 | Elaboración de gráficos estadísticos y cartográficos. |
| 11 | Exportación de gráficos y collage final. |

El archivo completo se encuentra disponible en:

**[Consultar código fuente en R](scripts/EDA_JUNIN_2025.R)**

---

## 5. Aplicación de conocimientos de RStudio

Esta sección documenta las herramientas de programación y
procesamiento de datos aplicadas durante el desarrollo del proyecto.

### 5.1. Paquetes utilizados

| Paquete | Aplicación en el proyecto |
|---|---|
| `haven` | Importación de archivos SPSS mediante `read_sav()`. |
| `tidyverse` | Herramientas integradas para manipulación y visualización de datos. |
| `dplyr` | Selección, filtrado, transformación, agrupación y resumen de observaciones. |
| `ggplot2` | Construcción de gráficos estadísticos y cartográficos. |
| `patchwork` | Integración de las siete visualizaciones en un collage. |
| `scales` | Formato de etiquetas y escalas numéricas. |
| `sf` | Procesamiento y representación de información geoespacial. |
| `geodata` | Descarga de límites administrativos mediante `gadm()`. |
| `ggrepel` | Distribución de etiquetas para evitar superposiciones en el mapa. |

Los paquetes `dplyr` y `ggplot2` se encuentran incluidos en
`tidyverse`.

### 5.2. Funciones de programación aplicadas

| Función | Aplicación práctica |
|---|---|
| `rm()` | Limpieza inicial del entorno de trabajo. |
| `gc()` | Liberación de memoria. |
| `setwd()` | Configuración del directorio de trabajo. |
| `library()` | Carga de paquetes. |
| `read_sav()` | Importación de las bases ENAHO. |
| `names()` | Identificación de los nombres de variables. |
| `toupper()` | Estandarización de nombres en mayúsculas. |
| `dim()` | Identificación de filas y columnas. |
| `grep()` | Búsqueda de variables según patrones de texto. |
| `paste()` | Construcción del identificador del hogar. |
| `unique()` | Identificación de valores únicos. |
| `intersect()` | Comprobación de identificadores coincidentes. |
| `left_join()` | Integración de las bases de datos. |
| `select()` | Selección de variables relevantes. |
| `filter()` | Filtrado territorial y de observaciones válidas. |
| `mutate()` | Construcción de nuevas variables. |
| `case_when()` | Clasificación de observaciones por categorías. |
| `group_by()` | Agrupación por pobreza y provincia. |
| `summarise()` | Elaboración de estadísticas descriptivas. |
| `arrange()` | Ordenamiento de los resultados. |
| `glimpse()` | Inspección de la estructura de los datos. |
| `substr()` | Extracción de códigos geográficos. |
| `factor()` | Ordenamiento de categorías del tamaño del hogar. |
| `mean()` | Cálculo del promedio. |
| `median()` | Cálculo de la mediana. |
| `quantile()` | Identificación de límites percentilares. |
| `cor()` | Cálculo de la correlación de Pearson. |
| `n()` | Conteo de observaciones por grupo. |
| `write.csv()` | Exportación de tablas estadísticas. |
| `ggsave()` | Exportación de gráficos en formato PNG. |

### 5.3. Importación de los datos

Las bases se importaron en su formato original SPSS mediante
el paquete `haven`.

```r
modulo5 <- read_sav("Enaho01a-2025-500.sav")
sumaria <- read_sav("Sumaria-2025.sav")

names(modulo5) <- toupper(names(modulo5))
names(sumaria) <- toupper(names(sumaria))
```

La estandarización de los nombres facilita la identificación
de variables y la integración de los archivos.

### 5.4. Integración de las bases de datos

Para vincular los módulos se construyó un identificador común
a partir de las variables `CONGLOME`, `VIVIENDA` y `HOGAR`.

```r
modulo5 <- modulo5 %>%
  mutate(
    ID_HOGAR = paste(
      CONGLOME, VIVIENDA, HOGAR,
      sep = "_"
    )
  )

sumaria <- sumaria %>%
  mutate(
    ID_HOGAR = paste(
      CONGLOME, VIVIENDA, HOGAR,
      sep = "_"
    )
  )

datos_completos <- modulo5 %>%
  left_join(sumaria, by = "ID_HOGAR")
```

La función `left_join()` permite incorporar las características
económicas del hogar a los registros del módulo de empleo e ingresos.

### 5.5. Filtrado de la información

Se seleccionaron las observaciones correspondientes al
departamento de Junín, identificado mediante el código 12.

```r
datos_completos <- datos_completos %>%
  mutate(
    DEPARTAMENTO = substr(
      as.character(UBIGEO.x), 1, 2
    )
  )

junin <- datos_completos %>%
  filter(DEPARTAMENTO == "12")
```

Este procedimiento permite delimitar territorialmente el
análisis a partir de una base de alcance nacional.

### 5.6. Transformación de variables

Se construyeron indicadores per cápita mediante la división
del ingreso y gasto del hogar entre su número de integrantes.

```r
eda_junin <- eda_junin %>%
  mutate(
    INGRESO_PCAPITA =
      as.numeric(INGHOG1D) /
      as.numeric(MIEPERHO),

    GASTO_PCAPITA =
      as.numeric(GASHOG1D) /
      as.numeric(MIEPERHO)
  )
```

También se aplicó `case_when()` para clasificar las observaciones
según pobreza, sexo, provincia y tamaño del hogar.

Por ejemplo, para la condición de pobreza:

```r
POBREZA_CATEGORIA = case_when(
  as.numeric(POBREZA) == 3 ~ "No pobre",
  as.numeric(POBREZA) == 2 ~ "Pobre",
  as.numeric(POBREZA) == 1 ~ "Pobre extremo",
  TRUE ~ "Sin información"
)
```

### 5.7. Tratamiento de observaciones faltantes

Se excluyeron los registros que no contaban con información
sobre el ingreso per cápita o la condición de pobreza.

```r
eda_analisis <- eda_junin %>%
  filter(
    !is.na(INGRESO_PCAPITA),
    !is.na(POBREZA)
  )
```

En los cálculos estadísticos se utilizó `na.rm = TRUE`
cuando correspondía.

### 5.8. Elaboración de estadísticas descriptivas

La combinación de `group_by()` y `summarise()` permitió
calcular frecuencias, porcentajes y promedios por condición
de pobreza.

```r
tabla_pobreza <- eda_analisis %>%
  group_by(POBREZA_CATEGORIA) %>%
  summarise(
    N = n(),
    Porcentaje = round(
      n() / nrow(eda_analisis) * 100, 2
    ),
    Ingreso_pc_promedio = mean(
      INGRESO_PCAPITA, na.rm = TRUE
    ),
    Gasto_pc_promedio = mean(
      GASTO_PCAPITA, na.rm = TRUE
    )
  )
```

Este procedimiento convierte los microdatos en información
estadística resumida, facilitando la comparación económica
entre los grupos seleccionados.

### 5.9. Exportación de resultados

Las tablas se exportaron en formato CSV.

```r
write.csv(
  tabla_pobreza,
  "tabla_pobreza_2025.csv",
  row.names = FALSE
)

write.csv(
  tabla_provincia,
  "tabla_provincias_junin_2025.csv",
  row.names = FALSE
)
```

Los siete gráficos individuales y el collage se guardaron
en formato PNG con una resolución de 300 dpi.

---

## 6. Variables del análisis

### 6.1. Variables originales

| Variable | Descripción | Aplicación |
|---|---|---|
| `CONGLOME` | Identificador del conglomerado | Integración |
| `VIVIENDA` | Identificador de la vivienda | Integración |
| `HOGAR` | Identificador del hogar | Integración |
| `UBIGEO` | Código de ubicación geográfica | Filtro territorial |
| `MIEPERHO` | Número de miembros del hogar | Tamaño y cálculo per cápita |
| `INGHOG1D` | Ingreso bruto del hogar | Capacidad económica |
| `GASHOG1D` | Gasto monetario del hogar | Aproximación al consumo monetario |
| `POBREZA` | Condición de pobreza monetaria | Segmentación |
| `P207` | Sexo de la persona registrada | Comparación demográfica |
| `FACTOR07` | Factor de expansión anual | Variable seleccionada, no aplicada |

El script también selecciona variables complementarias como
`PERCEPHO`, `LINEA`, `LINEAV`, `POBREZAV`, `P204`, `P205`,
`P208A`, `P209`, `P301A`, `INGMO1HD`, `INGMO2HD` e `INGHOG2D`.

Estas variables forman parte de la base preparada, aunque
no todas intervienen directamente en las visualizaciones finales.

### 6.2. Variables construidas

| Variable | Construcción o clasificación |
|---|---|
| `ID_HOGAR` | Combinación de conglomerado, vivienda y hogar. |
| `DEPARTAMENTO` | Primeros dos dígitos del UBIGEO. |
| `INGRESO_PCAPITA` | Ingreso bruto dividido entre miembros del hogar. |
| `GASTO_PCAPITA` | Gasto monetario dividido entre miembros del hogar. |
| `LOG_INGRESO` | Logaritmo natural del ingreso per cápita más uno. |
| `POBREZA_CATEGORIA` | No pobre, pobre y pobre extremo. |
| `SEXO_CATEGORIA` | Hombre y mujer. |
| `COD_PROV` | Primeros cuatro dígitos del UBIGEO normalizado. |
| `PROVINCIA` | Clasificación de las nueve provincias de Junín. |
| `TAMANO_HOGAR` | Clasificación por número de miembros. |

La variable `LOG_INGRESO` fue construida durante el procesamiento,
pero las visualizaciones finales utilizan principalmente el
ingreso per cápita expresado en soles.

### 6.3. Indicadores económicos

**Ingreso per cápita anual:**

$$
Y_{pc}=\frac{Y_h}{N_h}
$$

**Gasto per cápita anual:**

$$
G_{pc}=\frac{G_h}{N_h}
$$

Donde:

- $Y_{pc}$: ingreso per cápita anual.
- $G_{pc}$: gasto per cápita anual.
- $Y_h$: ingreso bruto del hogar.
- $G_h$: gasto monetario del hogar.
- $N_h$: número de miembros del hogar.

Estos indicadores permiten comparar los recursos económicos
de hogares con diferente número de integrantes.

### 6.4. Clasificación del tamaño del hogar

| Categoría | Número de integrantes |
|---|---:|
| Pequeño | 1 a 2 |
| Mediano | 3 a 4 |
| Grande | 5 a 6 |
| Muy grande | 7 o más |

### 6.5. Clasificación de pobreza

| Código ENAHO | Categoría |
|:---:|---|
| 1 | Pobre extremo |
| 2 | Pobre |
| 3 | No pobre |

La clasificación de pobreza procede directamente de la
variable `POBREZA` de la ENAHO. No fue estimada nuevamente
a partir de los ingresos calculados en el proyecto.

---

## 7. Principales resultados

### Resumen estadístico

| Indicador | Resultado |
|---|---:|
| Registros analizados | 3 662 |
| Ingreso per cápita anual promedio | S/ 12 774 |
| Mediana del ingreso per cápita anual | S/ 10 435 |
| Correlación general entre ingreso y gasto | 0,722 |
| Coeficiente de determinación general (r²) | 0,521 |
| Ingreso promedio del segmento no pobre | S/ 13 788 |
| Ingreso promedio del segmento pobre | S/ 5 491 |
| Ingreso promedio del segmento pobre extremo | S/ 3 044 |
| Gasto promedio del segmento pobre extremo | S/ 1 469 |
| Diferencia relativa de ingreso entre no pobres y pobres extremos | 77,9 % |

### Distribución por condición de pobreza

| Condición | Registros | Porcentaje | Ingreso pc. anual | Gasto pc. anual |
|---|---:|---:|---:|---:|
| No pobre | 3 227 | 88,12 % | S/ 13 788 | S/ 7 809 |
| Pobre | 392 | 10,70 % | S/ 5 491 | S/ 2 736 |
| Pobre extremo | 43 | 1,17 % | S/ 3 044 | S/ 1 469 |
| **Total** | **3 662** | **100 %** | — | — |

*Fuente: elaboración propia con microdatos de la ENAHO 2025.*

*Los porcentajes pueden presentar pequeñas diferencias por redondeo.
Las cifras corresponden a registros analizados sin factores
de expansión.*

### Interpretación general

Los resultados muestran una distribución heterogénea del ingreso
y diferencias importantes entre las categorías de pobreza.

Los segmentos en pobreza y pobreza extrema registran menores
niveles de ingreso y gasto per cápita, lo que evidencia mayores
restricciones económicas dentro de las observaciones analizadas.

---

## 8. Análisis exploratorio y visualizaciones

El proyecto comprende siete visualizaciones que integran análisis
univariado, bivariado, multivariado descriptivo y territorial.

### Resumen de las técnicas aplicadas

| Gráfico | Tipo de análisis | Técnica de visualización |
|:---:|---|---|
| 1 | Univariado | Histograma y densidad |
| 2 | Bivariado segmentado | Dispersión y ajuste lineal |
| 3 | Bivariado | Violín, caja y promedio |
| 4 | Bivariado | Barras por condición de pobreza |
| 5 | Multivariado descriptivo | Cajas agrupadas y dispersión |
| 6 | Bivariado territorial | Barras horizontales |
| 7 | Geoespacial descriptivo | Mapa coroplético |

---

### Gráfico 1. Distribución y densidad del ingreso per cápita

<div align="center">

![Distribución del ingreso](figures/grafico_01_ingreso_percapita_2025.png)

</div>

**Tipo de análisis:** univariado.

**Variable:** ingreso per cápita anual.

**Funciones de R aplicadas:**

- `geom_histogram()`
- `geom_density()`
- `geom_vline()`
- `mean()`
- `median()`
- `quantile()`

**Lectura del gráfico:**

El histograma muestra la distribución del ingreso mediante
40 intervalos, mientras que la curva de densidad representa
de forma suavizada la concentración de las observaciones.

Las líneas verticales identifican la media y la mediana.

**Interpretación económica:**

La media del ingreso per cápita anual asciende a S/ 12 774
y la mediana alcanza S/ 10 435.

La media superior a la mediana, junto con la forma de la
distribución, evidencia una asimetría positiva. Los registros
con ingresos elevados influyen sobre el promedio general.

Esto sugiere que la media, por sí sola, no describe
adecuadamente todas las condiciones económicas observadas.

Para facilitar la representación gráfica se utiliza como
límite superior el percentil 95 del ingreso.

---

### Gráfico 2. Relación entre ingreso y gasto per cápita

<div align="center">

![Relación ingreso y gasto](figures/grafico_02_ingreso_vs_gasto_2025.png)

</div>

**Tipo de análisis:** bivariado segmentado.

**Variables:**

- Ingreso per cápita anual.
- Gasto per cápita anual.
- Condición de pobreza como variable de segmentación.

**Funciones de R aplicadas:**

- `geom_point()`
- `geom_smooth(method = "lm")`
- `geom_abline()`
- `facet_wrap()`
- `cor()`

**Lectura del gráfico:**

Cada punto representa una observación analizada.

La línea continua muestra el ajuste lineal dentro de cada
categoría de pobreza y la banda sombreada representa la
incertidumbre del ajuste.

La línea diagonal discontinua representa la igualdad entre
el ingreso y el gasto monetario per cápita.

Los paneles permiten comparar separadamente los segmentos
no pobre, pobre y pobre extremo.

**Interpretación económica:**

La correlación general de Pearson es de 0,722, lo que
indica una asociación lineal positiva entre el ingreso
y el gasto per cápita.

Los registros con mayores ingresos tienden a presentar
mayores gastos monetarios, lo que es consistente con
diferencias en la capacidad económica y de consumo.

El cuadrado de la correlación es de 0,521. En una regresión
lineal simple con intercepto y sobre los mismos pares de
datos, este valor equivale al coeficiente de determinación.

Los indicadores de correlación y r² corresponden al
conjunto general de observaciones con datos completos,
no a cada panel por separado.

Las rectas de los paneles se ajustan sobre datos filtrados
mediante los percentiles 95 del ingreso y del gasto.

El resultado representa una asociación descriptiva y no
demuestra una relación causal.

---

### Gráfico 3. Ingreso per cápita según tamaño del hogar

<div align="center">

![Ingreso y tamaño del hogar](figures/grafico_03_tamano_hogar_2025.png)

</div>

**Tipo de análisis:** bivariado.

**Variables:**

- Ingreso per cápita anual.
- Tamaño del hogar.

**Funciones de R aplicadas:**

- `geom_violin()`
- `geom_boxplot()`
- `stat_summary()`
- `factor()`

**Lectura del gráfico:**

El violín representa la distribución del ingreso dentro
de cada categoría de tamaño del hogar.

La caja permite observar la mediana y los cuartiles,
mientras que el rombo rosado identifica el promedio
de los datos utilizados en la representación.

**Interpretación económica:**

Los hogares de mayor tamaño tienden a presentar menores
niveles de ingreso per cápita en las distribuciones
representadas, especialmente aquellos conformados por
siete o más integrantes.

Desde una perspectiva económica, una mayor cantidad de
miembros implica distribuir los recursos disponibles entre
más personas, aunque esta relación también depende de los
ingresos totales y del número de perceptores del hogar.

El gráfico no establece que el tamaño del hogar sea una
causa directa de la pobreza.

---

### Gráfico 4. Priorización según condición de pobreza

<div align="center">

![Priorización por pobreza](figures/grafico_04_pobreza_priorizacion_2025.png)

</div>

**Tipo de análisis:** bivariado.

**Variables:**

- Condición de pobreza.
- Ingreso per cápita anual promedio.

**Funciones de R aplicadas:**

- `group_by()`
- `summarise()`
- `reorder()`
- `geom_col()`
- `geom_text()`

**Lectura del gráfico:**

Las barras comparan el ingreso per cápita anual promedio
de las tres categorías de pobreza.

Las etiquetas presentan los valores monetarios y el número
de observaciones de cada categoría.

**Interpretación económica:**

El ingreso promedio disminuye considerablemente al pasar
del segmento no pobre al pobre y posteriormente al
pobre extremo.

El segmento en pobreza extrema presenta un ingreso
per cápita anual promedio de S/ 3 044, frente a
S/ 13 788 del segmento no pobre.

Este resultado constituye la principal evidencia para
priorizar a la población en pobreza extrema como segmento
de mayor vulnerabilidad económica dentro del análisis.

---

### Gráfico 5. Ingreso per cápita según sexo y pobreza

<div align="center">

![Ingreso según sexo y pobreza](figures/grafico_05_brecha_sexo_pobreza_2025.png)

</div>

**Tipo de análisis:** multivariado descriptivo.

**Variables:**

- Ingreso per cápita anual del hogar.
- Sexo de la persona registrada.
- Condición de pobreza.

**Funciones de R aplicadas:**

- `geom_jitter()`
- `geom_boxplot()`
- `position_jitterdodge()`
- `scale_fill_manual()`
- `scale_color_manual()`

**Lectura del gráfico:**

Las cajas agrupadas permiten comparar las distribuciones
del ingreso per cápita asociado a hombres y mujeres
dentro de cada categoría de pobreza.

Los puntos muestran las observaciones individuales,
desplazadas ligeramente para reducir la superposición.

**Interpretación económica:**

Las diferencias económicas más visibles corresponden
a las categorías de pobreza.

El gráfico permite explorar si las distribuciones del
ingreso familiar per cápita presentan diferencias según
el sexo de las personas registradas.

Sin embargo, el indicador corresponde al ingreso per
cápita del hogar y no al ingreso laboral individual.
Por tanto, no permite establecer directamente una
brecha salarial entre hombres y mujeres.

---

### Gráfico 6. Análisis territorial de la pobreza

<div align="center">

![Pobreza por provincia](figures/grafico_06_provincias_junin_2025.png)

</div>

**Tipo de análisis:** bivariado territorial.

**Variables:**

- Provincia de residencia.
- Porcentaje de registros en pobreza.
- Ingreso per cápita promedio como información complementaria.

**Funciones de R aplicadas:**

- `group_by()`
- `summarise()`
- `arrange()`
- `geom_col()`
- `geom_text()`
- `coord_flip()`
- `scale_fill_gradient()`

**Lectura del gráfico:**

Las barras horizontales ordenan las provincias según
el porcentaje de observaciones clasificadas en pobreza
o pobreza extrema.

Las etiquetas incorporan el ingreso per cápita promedio
de cada provincia.

**Resultados provinciales:**

| Provincia | Registros | Pobreza muestral | Ingreso pc. anual promedio |
|---|---:|---:|---:|
| Junín | 84 | 21,4 % | S/ 8 746 |
| Jauja | 375 | 17,6 % | S/ 9 852 |
| Concepción | 171 | 16,4 % | S/ 9 868 |
| Chanchamayo | 443 | 16,0 % | S/ 12 088 |
| Tarma | 281 | 16,0 % | S/ 9 153 |
| Yauli | 134 | 14,9 % | S/ 12 494 |
| Satipo | 553 | 13,0 % | S/ 10 246 |
| Huancayo | 1 463 | 7,3 % | S/ 15 927 |
| Chupaca | 158 | 5,1 % | S/ 13 233 |

*Fuente: elaboración propia con datos de la ENAHO 2025.*

**Interpretación económica:**

Las provincias de Junín, Jauja y Concepción presentan
los mayores porcentajes muestrales de pobreza.

Por otra parte, Huancayo registra el mayor ingreso per
cápita promedio entre las provincias analizadas.

Estos resultados permiten explorar la heterogeneidad
territorial de las condiciones económicas.

Las diferencias en el número de observaciones y la ausencia
de ponderación impiden interpretar estos porcentajes como
estimaciones oficiales de pobreza provincial.

---

### Gráfico 7. Mapa geográfico de pobreza en Junín

<div align="center">

![Mapa geográfico de Junín](figures/grafico_07_mapa_geografico_junin_2025.png)

</div>

**Tipo de análisis:** geoespacial descriptivo.

**Paquetes aplicados:**

- `sf`
- `geodata`
- `ggrepel`
- `ggplot2`

**Funciones principales:**

- `gadm()`
- `st_as_sf()`
- `st_centroid()`
- `st_coordinates()`
- `iconv()`
- `left_join()`
- `geom_sf()`
- `geom_label_repel()`

**Procedimiento cartográfico:**

1. Descarga de los límites administrativos provinciales
   del Perú.
2. Conversión de los datos geográficos a formato `sf`.
3. Selección del departamento de Junín.
4. Normalización de los nombres provinciales.
5. Integración del mapa con la tabla de resultados.
6. Cálculo de centroides y coordenadas para las etiquetas.
7. Elaboración del mapa coroplético.

**Interpretación económica:**

La intensidad del color representa el porcentaje muestral
de pobreza correspondiente a cada provincia.

Los tonos más oscuros identifican mayores porcentajes,
mientras que los tonos claros representan porcentajes
relativamente menores.

Esta visualización facilita la identificación espacial
de diferencias económicas y complementa el análisis
estadístico del gráfico anterior.

No constituye un mapa oficial de pobreza provincial.

---

## 9. Priorización del problema económico

### Identificación inicial

Los primeros gráficos permiten reconocer tres características
de interés:

- Heterogeneidad en la distribución del ingreso.
- Asociación positiva entre ingreso y gasto.
- Diferencias de ingreso per cápita según tamaño del hogar.

A partir de estos resultados, el análisis por condición
de pobreza permite identificar el segmento con mayores
restricciones económicas.

### Segmento priorizado

> **Población registrada en condición de pobreza extrema
> en el departamento de Junín.**

La priorización se fundamenta en la intensidad de su
vulnerabilidad económica y no únicamente en el número
de observaciones.

| Indicador | No pobre | Pobre extremo |
|---|---:|---:|
| Registros | 3 227 | 43 |
| Ingreso pc. anual promedio | S/ 13 788 | S/ 3 044 |
| Gasto pc. anual promedio | S/ 7 809 | S/ 1 469 |
| Ingreso pc. mensual equivalente | S/ 1 149 | S/ 254 |
| Gasto pc. mensual equivalente | S/ 651 | S/ 122 |

*Los valores mensuales son conversiones de los promedios
anuales originales mediante su división entre doce.*

### Diferencia relativa de ingresos

$$
Brecha=
\frac{Y_{NP}-Y_{PE}}{Y_{NP}}\times100
$$

Donde:

- $Y_{NP}$: ingreso promedio del segmento no pobre.
- $Y_{PE}$: ingreso promedio del segmento pobre extremo.

$$
Brecha=
\frac{13788-3044}{13788}\times100
\approx77.9\%
$$

El segmento pobre extremo registra un ingreso per cápita
promedio aproximadamente un 77,9 % inferior al segmento
no pobre.

### Justificación económica

La pobreza extrema se prioriza porque presenta los menores
niveles de ingreso y gasto per cápita entre las categorías
analizadas.

Esta situación refleja mayores restricciones en los
recursos disponibles para atender las necesidades
económicas de sus integrantes.

Aunque representa un número reducido de observaciones,
su relevancia económica se encuentra en la severidad
de las condiciones identificadas.

### Secuencia de priorización

```mermaid
flowchart TD
    A["Distribución heterogénea del ingreso"] --> B["Diferencias en la capacidad económica"]
    B --> C["Comparación según condición de pobreza"]
    C --> D["Identificación de los menores ingresos"]
    D --> E["Segmento priorizado: pobreza extrema"]
    E --> F["Análisis complementario de ingreso, gasto y características socioeconómicas"]

    classDef normal fill:#F8EEEE,stroke:#9B1C31,color:#3B1018
    classDef prioridad fill:#8B1538,stroke:#650D25,color:#FFFFFF

    class A,B,C,D,F normal
    class E prioridad
```

---

## 10. Análisis final: relación entre las variables

El análisis conjunto de las visualizaciones permite
integrar las principales dimensiones económicas del
proyecto.

| Relación analizada | Resultado descriptivo | Interpretación económica |
|---|---|---|
| Ingreso y gasto | Correlación positiva de 0,722. | Los mayores ingresos se asocian con mayores niveles de gasto monetario. |
| Ingreso y tamaño del hogar | Menores ingresos per cápita en los hogares de mayor tamaño, según las distribuciones representadas. | Los recursos disponibles se distribuyen entre un número diferente de integrantes. |
| Ingreso y pobreza | El segmento pobre extremo presenta los menores ingresos promedio. | Se identifica una mayor restricción económica relativa. |
| Gasto y pobreza | El gasto promedio disminuye entre las categorías de mayor pobreza. | Existen diferencias en la capacidad de gasto monetario. |
| Ingreso, sexo y pobreza | Las diferencias más visibles corresponden a las categorías de pobreza. | Se exploran desigualdades en los recursos familiares, no brechas salariales individuales. |
| Pobreza y territorio | Se observan diferencias entre provincias. | Las condiciones económicas presentan heterogeneidad territorial dentro de la muestra. |

### Integración de los resultados

La relación positiva entre ingreso y gasto permite reconocer
diferencias en la capacidad económica de las observaciones
analizadas.

Estas diferencias se complementan con la comparación por
tamaño del hogar y condición de pobreza, que permite
identificar al segmento pobre extremo como el grupo con
menores recursos per cápita.

El análisis demográfico y territorial amplía la descripción
de las condiciones económicas, mostrando que la
vulnerabilidad no presenta una distribución homogénea.

Las relaciones observadas constituyen resultados
exploratorios y no permiten determinar efectos causales.

---

## 11. Collage integral de resultados

<div align="center">

![Análisis socioeconómico integral de Junín](figures/collage_7_graficos_junin_2025.png)

**Figura resumen. Análisis socioeconómico integral de Junín — ENAHO 2025.**

[Visualizar collage en resolución completa](figures/collage_7_graficos_junin_2025.png)

</div>

El collage integra los seis gráficos estadísticos y el
mapa geográfico mediante el paquete `patchwork`.

Se utilizaron las funciones `plot_layout()` y
`plot_annotation()` para organizar las visualizaciones
e incorporar un título, subtítulo y fuente común.

El resultado final fue exportado en formato PNG,
con dimensiones de 20 × 14 pulgadas y resolución de
300 dpi.

---

## 12. Organización del repositorio

```text
analisis-socioeconomico-junin-2025/
│
├── data/
│   ├── Enaho01a-2025-500.sav
│   ├── Sumaria-2025.sav
│   ├── tabla_pobreza_2025.csv
│   └── tabla_provincias_junin_2025.csv
│
├── figures/
│   ├── grafico_01_ingreso_percapita_2025.png
│   ├── grafico_02_ingreso_vs_gasto_2025.png
│   ├── grafico_03_tamano_hogar_2025.png
│   ├── grafico_04_pobreza_priorizacion_2025.png
│   ├── grafico_05_brecha_sexo_pobreza_2025.png
│   ├── grafico_06_provincias_junin_2025.png
│   ├── grafico_07_mapa_geografico_junin_2025.png
│   └── collage_7_graficos_junin_2025.png
│
├── scripts/
│   └── EDA_JUNIN_2025.R
│
├── .gitattributes
└── README.md
```

| Elemento | Contenido |
|---|---|
| `data/` | Bases originales de la ENAHO y tablas estadísticas. |
| `figures/` | Siete gráficos individuales y collage final. |
| `scripts/` | Código fuente completo del análisis. |
| `.gitattributes` | Configuración del almacenamiento mediante Git LFS. |
| `README.md` | Documentación del proyecto y guía de ejecución. |

### Gestión de archivos grandes

El archivo `Enaho01a-2025-500.sav` tiene un tamaño aproximado
de 137 MB y se encuentra almacenado mediante Git Large
File Storage (Git LFS).

Esta herramienta permite incorporar archivos que superan
el límite convencional de GitHub.

El repositorio conserva la base de datos, el código y los
resultados, facilitando su consulta y reproducción.

---

## 13. Instrucciones para reproducir el proyecto

### 13.1. Requisitos

- Tener instalado R.
- Tener instalado RStudio.
- Contar con conexión a internet para instalar paquetes
  y descargar los límites administrativos de GADM.
- Disponer de las dos bases de datos originales en la
  carpeta `data`.

### 13.2. Descargar el repositorio

**Opción A: mediante GitHub Desktop**

Clonar el repositorio utilizando la siguiente dirección:

```text
https://github.com/AdautoValery13/analisis-socioeconomico-junin-2025
```

**Opción B: mediante Git y Git LFS**

```bash
git lfs install

git clone https://github.com/AdautoValery13/analisis-socioeconomico-junin-2025.git

cd analisis-socioeconomico-junin-2025

git lfs pull
```

Esta opción requiere tener instalados Git y Git LFS.

**Opción C: descarga como archivo ZIP**

Seleccionar **Code > Download ZIP** en la página principal
del repositorio.

Después de descomprimir el archivo, comprobar que la base
del módulo 500 se encuentre completa.

Si la descarga ZIP contiene solamente un archivo de
referencia de Git LFS, descargar la base individualmente
desde el repositorio:

[Descargar módulo 500](data/Enaho01a-2025-500.sav)

También se pueden obtener las bases originales desde el
[Portal de Microdatos del INEI](https://proyectos.inei.gob.pe/microdatos/).

Ambas bases deben conservar sus nombres originales y
colocarse en la carpeta `data`.

### 13.3. Instalar los paquetes necesarios

Ejecutar una sola vez en la consola de RStudio:

```r
install.packages(c(
  "haven",
  "tidyverse",
  "patchwork",
  "scales",
  "sf",
  "geodata",
  "ggrepel"
))
```

### 13.4. Configurar el directorio de trabajo

Abrir el archivo:

```text
scripts/EDA_JUNIN_2025.R
```

El código original contiene una ruta de trabajo
correspondiente a la computadora donde fue desarrollado.

Antes de ejecutarlo, modificar la instrucción `setwd()`
de la primera sección para que apunte a la carpeta `data`
del proyecto descargado.

Por ejemplo:

```r
setwd("D:/analisis-socioeconomico-junin-2025/data")
```

La ruta debe adaptarse a la ubicación real de los archivos
en cada computadora.

### 13.5. Comprobar los archivos

Desde la consola de RStudio, verificar la existencia de
las bases de datos:

```r
getwd()

list.files()

file.exists("Enaho01a-2025-500.sav")

file.exists("Sumaria-2025.sav")
```

Las dos últimas instrucciones deben devolver `TRUE`.

También debe existir la carpeta `figures`, ubicada al
mismo nivel que la carpeta `data`.

### 13.6. Ejecutar el código

1. Abrir el script principal en RStudio.
2. Ajustar la ruta del directorio de trabajo.
3. Comprobar que los paquetes estén instalados.
4. Reiniciar la sesión de R para iniciar con un entorno limpio.
5. Ejecutar el script completo mediante **Source**.
6. Revisar los resultados generados.

El código produce:

- Dos tablas estadísticas en formato CSV.
- Siete visualizaciones individuales en formato PNG.
- Un collage integral de resultados.

### 13.7. Verificación de los resultados generados

Desde el directorio `data`, se pueden comprobar los
archivos mediante:

```r
list.files(pattern = "\\.csv$")

list.files(
  "../figures",
  pattern = "\\.png$"
)
```

Estas instrucciones permiten verificar la existencia de
las tablas y visualizaciones exportadas.

### 13.8. Posibles errores y soluciones

<details>
<summary><b>Error: there is no package called...</b></summary>

El paquete requerido no está instalado.

Solución:

```r
install.packages("nombre_del_paquete")
```

Después, volver a ejecutar el script.

</details>

<details>
<summary><b>Error: cannot change working directory</b></summary>

La ruta indicada en `setwd()` no coincide con la
ubicación del proyecto.

Verificar la dirección de la carpeta `data` y modificar
la ruta correspondiente.

En Windows se recomienda utilizar barras `/` en las rutas
escritas dentro de R.

</details>

<details>
<summary><b>Error al importar una base de datos SAV</b></summary>

Comprobar que los archivos existan y que sus nombres
coincidan exactamente con los utilizados en `read_sav()`.

Si el archivo del módulo 500 descargado tiene solamente
unos pocos bytes, puede tratarse de una referencia
de Git LFS.

Descargar nuevamente la base completa o recuperarla desde
el portal de microdatos del INEI.

</details>

<details>
<summary><b>Error al generar el mapa geográfico</b></summary>

La función `gadm()` requiere acceder a los límites
administrativos disponibles en internet.

Comprobar la conexión y la instalación de los paquetes
`geodata`, `sf` y `ggrepel`.

</details>

<details>
<summary><b>Advertencias por valores fuera de los límites de los gráficos</b></summary>

Algunas visualizaciones utilizan percentiles y límites
de escala para facilitar la representación.

Estas instrucciones pueden excluir observaciones de
determinados cálculos gráficos y generar advertencias.

Una advertencia no necesariamente implica que el código
haya dejado de ejecutarse.

</details>

<details>
<summary><b>Error al guardar las visualizaciones</b></summary>

Verificar que exista la carpeta `figures` y que esté
ubicada al mismo nivel que `data`.

Si no existe, puede crearse desde el directorio `data`:

```r
dir.create("../figures", showWarnings = FALSE)
```

Después, volver a ejecutar las instrucciones de exportación.

</details>

---

## 14. Conclusiones

### Conclusiones económicas

1. La distribución del ingreso per cápita presenta
   heterogeneidad económica y asimetría positiva,
   reflejada en una media superior a la mediana.

2. Existe una asociación lineal positiva entre el ingreso
   y el gasto per cápita, lo que evidencia diferencias
   en la capacidad económica y de consumo monetario
   de las observaciones analizadas.

3. Los hogares de mayor tamaño tienden a presentar
   menores niveles de ingreso per cápita en las
   distribuciones representadas, aunque esta relación
   también depende de los recursos totales del hogar.

4. La población en condición de pobreza extrema
   constituye el segmento priorizado debido a sus
   menores niveles de ingreso y gasto per cápita.
   Su ingreso promedio es aproximadamente un 77,9 %
   inferior al registrado en el segmento no pobre.

5. El análisis territorial muestra diferencias muestrales
   entre las nueve provincias de Junín, proporcionando
   información exploratoria para posteriores análisis
   sobre pobreza y desigualdad económica.

### Conclusiones sobre la aplicación de RStudio

1. La integración de bases públicas mediante identificadores
   comunes permite construir conjuntos de datos orientados
   al análisis de problemas económicos.

2. Las funciones de `dplyr` facilitan la selección, limpieza,
   clasificación, transformación y resumen de grandes
   volúmenes de información.

3. El uso de `ggplot2` permite representar distribuciones,
   relaciones entre variables y diferencias económicas
   mediante diversos tipos de visualizaciones.

4. Los paquetes geoespaciales amplían las posibilidades
   del análisis descriptivo al incorporar la dimensión
   territorial de los datos económicos.

5. La organización del código y su publicación en GitHub
   facilitan la consulta, documentación y reproducción
   del procesamiento realizado.

---

## 15. Fuentes y recursos de consulta

### Fuentes de información

- Instituto Nacional de Estadística e Informática (INEI).
  [Portal institucional](https://www.inei.gob.pe/).

- Instituto Nacional de Estadística e Informática (INEI).
  [Portal de Microdatos — ENAHO 2025](https://proyectos.inei.gob.pe/microdatos/).

- Global Administrative Areas.
  [GADM](https://gadm.org/).

### Documentación de las herramientas

- [The R Project for Statistical Computing](https://www.r-project.org/)
- [RStudio — Posit](https://posit.co/)
- [Tidyverse](https://www.tidyverse.org/)
- [Documentación de dplyr](https://dplyr.tidyverse.org/)
- [Documentación de ggplot2](https://ggplot2.tidyverse.org/)
- [Documentación de haven](https://haven.tidyverse.org/)
- [Documentación de patchwork](https://patchwork.data-imaginist.com/)
- [Documentación de sf](https://r-spatial.github.io/sf/)
- [Git Large File Storage](https://git-lfs.com/)

---

<div align="center">

**UNIVERSIDAD NACIONAL DEL CENTRO DEL PERÚ**

**FACULTAD DE ECONOMÍA**

Evaluación Final de Ofimática — Módulo IV de RStudio

Adauto Cuarez Valery Jadyra · Taipe Matamoros Alvin Augusto · Valero Taipe Victor Manuel

**Huancayo, Perú — 2026**

Proyecto desarrollado con fines formativos mediante
herramientas de programación y análisis de datos económicos.

</div>
