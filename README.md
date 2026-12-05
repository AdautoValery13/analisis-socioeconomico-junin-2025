# Análisis Socioeconómico de los Hogares de Junín, 2025

**Evaluación Final – Módulo IV: RStudio**

Universidad Nacional del Centro del Perú (UNCP)  
Facultad de Economía

## 1. Integrantes

- Adauto Cuarez Valery Jadyra
- Taipe Matamoros Alvin Augusto
- Valero Taipe Victor Manuel

## 2. Descripción del proyecto

El presente proyecto desarrolla un análisis exploratorio de datos
(EDA) sobre las características socioeconómicas de los hogares
de la región Junín, utilizando los microdatos de la Encuesta
Nacional de Hogares (ENAHO) correspondiente al año 2025.

El análisis aborda la distribución del ingreso per cápita,
su relación con el gasto, el tamaño del hogar, la condición
de pobreza, las características demográficas y las diferencias
territoriales entre las nueve provincias de Junín.

Mediante técnicas estadísticas descriptivas y herramientas de
visualización en RStudio, se busca identificar segmentos
económicamente vulnerables y comprender las características
asociadas a dicha situación.

## 3. Objetivos

### Objetivo general

Analizar descriptivamente las características socioeconómicas
de los hogares de Junín durante el año 2025, identificando
segmentos en situación de vulnerabilidad económica.

### Objetivos específicos

- Examinar la distribución del ingreso per cápita.
- Analizar la relación entre el ingreso y el gasto per cápita.
- Comparar los ingresos según el tamaño del hogar.
- Identificar y priorizar los segmentos en condición de pobreza.
- Explorar las diferencias económicas según características
  demográficas y ubicación geográfica.

## 4. Fuente de datos

Los datos utilizados provienen del Instituto Nacional de
Estadística e Informática (INEI).

**Encuesta Nacional de Hogares – ENAHO 2025**

| Módulo | Contenido | Archivo |
|---|---|---|
| Módulo 500 | Empleo e ingresos | Enaho01a-2025-500.sav |
| Módulo 34 | Sumaria: variables socioeconómicas del hogar | Sumaria-2025.sav |

Fuente oficial:
[Portal de Microdatos del INEI](https://proyectos.inei.gob.pe/microdatos/)

Para la representación cartográfica se utilizaron los límites
administrativos provinciales proporcionados por
[GADM](https://gadm.org/).

## 5. Herramientas y tecnologías

![R](https://img.shields.io/badge/R-276DC3?logo=r&logoColor=white)
![RStudio](https://img.shields.io/badge/RStudio-75AADB?logo=rstudioide&logoColor=white)
![ggplot2](https://img.shields.io/badge/ggplot2-Data_Visualization-blue)
![ENAHO](https://img.shields.io/badge/ENAHO-2025-orange)
![INEI](https://img.shields.io/badge/Fuente-INEI-green)

### Paquetes utilizados

| Paquete | Aplicación |
|---|---|
| haven | Importación de bases de datos SPSS (.sav). |
| tidyverse | Limpieza, transformación y análisis de datos. |
| dplyr | Selección, filtrado, agrupación y resumen de variables. |
| ggplot2 | Elaboración de visualizaciones estadísticas. |
| patchwork | Integración de gráficos en un collage. |
| scales | Formato de escalas y etiquetas numéricas. |
| sf | Procesamiento de información geoespacial. |
| geodata | Obtención de límites administrativos. |
| ggrepel | Distribución de etiquetas en el mapa geográfico. |

## 6. Metodología

El proyecto presenta un enfoque cuantitativo, descriptivo
y exploratorio, basado en información secundaria de acceso
público.

El procesamiento comprende las siguientes etapas:

1. Importación de los módulos de la ENAHO 2025.
2. Identificación y selección de variables socioeconómicas.
3. Construcción de un identificador por hogar.
4. Integración de las bases de datos.
5. Filtrado de observaciones correspondientes a Junín.
6. Construcción de variables derivadas.
7. Elaboración de estadísticas descriptivas.
8. Análisis univariado y bivariado.
9. Priorización del segmento económicamente vulnerable.
10. Análisis demográfico y territorial.
11. Generación y exportación de las visualizaciones.

### Variables principales

| Variable | Descripción |
|---|---|
| INGHOG1D | Ingreso bruto del hogar. |
| GASHOG1D | Gasto monetario del hogar. |
| MIEPERHO | Número de miembros del hogar. |
| POBREZA | Condición de pobreza monetaria. |
| P207 | Sexo de la persona entrevistada. |
| UBIGEO | Identificación geográfica. |

### Variables construidas

- Ingreso per cápita anual.
- Gasto per cápita anual.
- Categoría de pobreza.
- Categoría de sexo.
- Tamaño del hogar.
- Provincia de residencia.

## 7. Organización del repositorio

```text
analisis-enaho-junin-2025/
│
├── data/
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
└── README.md
```

## 8. Visualizaciones estadísticas

### Gráfico 1. Distribución del ingreso per cápita

![Distribución del ingreso](figures/grafico_01_ingreso_percapita_2025.png)

El ingreso per cápita anual promedio asciende a S/ 12 774,
mientras que la mediana alcanza S/ 10 435. La diferencia
entre ambos indicadores y la asimetría positiva de la
distribución evidencian la heterogeneidad de los ingresos.

### Gráfico 2. Relación entre ingreso y gasto per cápita

![Ingreso y gasto](figures/grafico_02_ingreso_vs_gasto_2025.png)

Se observa una correlación positiva general de 0,722 entre
el ingreso y el gasto per cápita, con un coeficiente de
determinación de 0,521. Los registros con mayores ingresos
tienden a presentar mayores niveles de gasto.

### Gráfico 3. Ingreso per cápita según tamaño del hogar

![Tamaño del hogar](figures/grafico_03_tamano_hogar_2025.png)

En la distribución representada, los hogares con mayor
número de integrantes tienden a presentar menores niveles
de ingreso per cápita, especialmente aquellos conformados
por siete o más miembros.

### Gráfico 4. Priorización según condición de pobreza

![Priorización de la pobreza](figures/grafico_04_pobreza_priorizacion_2025.png)

Las diferencias de ingreso entre las categorías de pobreza
permiten identificar a la población en situación de pobreza
extrema como el segmento de mayor vulnerabilidad económica.

### Gráfico 5. Ingreso per cápita según sexo y pobreza

![Ingreso según sexo y pobreza](figures/grafico_05_brecha_sexo_pobreza_2025.png)

Se explora la distribución del ingreso per cápita del hogar
asignado a hombres y mujeres según su condición de pobreza.
Las diferencias económicas más marcadas se observan entre
las categorías de pobreza.

Este gráfico no representa una comparación directa de los
ingresos laborales individuales por sexo.

### Gráfico 6. Análisis territorial de la pobreza

![Pobreza por provincia](figures/grafico_06_provincias_junin_2025.png)

Los resultados descriptivos muestran diferencias territoriales
en las condiciones económicas de los registros analizados.
Las provincias de Junín, Jauja y Concepción presentan los
mayores porcentajes muestrales de pobreza.

### Gráfico 7. Mapa geográfico de pobreza en Junín

![Mapa de pobreza](figures/grafico_07_mapa_geografico_junin_2025.png)

La representación cartográfica permite visualizar la
distribución territorial de los porcentajes muestrales
de pobreza en las nueve provincias del departamento.

## 9. Priorización del problema económico

A partir del análisis descriptivo inicial, se identifica
la vulnerabilidad económica como el principal problema
de interés.

El segmento priorizado corresponde a la población en
condición de pobreza extrema, debido a que presenta los
menores niveles de ingreso y gasto per cápita.

### Resultados según condición de pobreza

| Condición | Registros | Porcentaje | Ingreso anual pc. | Gasto anual pc. |
|---|---:|---:|---:|---:|
| No pobre | 3 227 | 88,12 % | S/ 13 788 | S/ 7 809 |
| Pobre | 392 | 10,70 % | S/ 5 491 | S/ 2 736 |
| Pobre extremo | 43 | 1,17 % | S/ 3 044 | S/ 1 469 |

Fuente: Elaboración propia con datos de la ENAHO 2025.
Resultados descriptivos sin ponderar.

El ingreso per cápita promedio del segmento en pobreza
extrema es aproximadamente un 77,9 % inferior al del
segmento no pobre. Esta diferencia permite justificar
su priorización dentro del análisis exploratorio.

## 10. Principales resultados

| Indicador | Resultado |
|---|---:|
| Registros analizados | 3 662 |
| Ingreso per cápita anual promedio | S/ 12 774 |
| Mediana del ingreso per cápita anual | S/ 10 435 |
| Correlación entre ingreso y gasto | 0,722 |
| Coeficiente de determinación general | 0,521 |
| Ingreso promedio del segmento pobre extremo | S/ 3 044 |
| Brecha de ingreso: no pobre frente a pobre extremo | 77,9 % |
| Provincias analizadas | 9 |
| Visualizaciones elaboradas | 7 |

### Análisis territorial

| Provincia | Porcentaje muestral de pobreza | Ingreso anual pc. promedio |
|---|---:|---:|
| Junín | 21,4 % | S/ 8 746 |
| Jauja | 17,6 % | S/ 9 852 |
| Concepción | 16,4 % | S/ 9 868 |
| Chanchamayo | 16,0 % | S/ 12 088 |
| Tarma | 16,0 % | S/ 9 153 |
| Yauli | 14,9 % | S/ 12 494 |
| Satipo | 13,0 % | S/ 10 246 |
| Huancayo | 7,3 % | S/ 15 927 |
| Chupaca | 5,1 % | S/ 13 233 |

Fuente: Elaboración propia con datos de la ENAHO 2025.

## 11. Collage de resultados

![Análisis socioeconómico integral de Junín](figures/collage_7_graficos_junin_2025.png)

## 12. Conclusiones

1. La distribución del ingreso per cápita evidencia
   diferencias económicas entre los registros analizados,
   con una media superior a la mediana.

2. Existe una asociación positiva entre el ingreso y el
   gasto per cápita, lo que refleja diferencias en la
   capacidad económica y de consumo.

3. Los hogares de mayor tamaño tienden a presentar
   menores ingresos per cápita en las distribuciones
   representadas.

4. La población en pobreza extrema constituye el
   segmento de mayor vulnerabilidad económica, debido
   a sus menores niveles de ingreso y gasto.

5. El análisis territorial permite identificar diferencias
   muestrales entre las provincias de Junín, que pueden
   orientar posteriores investigaciones sobre pobreza
   y desigualdad económica.

## 13. Instrucciones para reproducir el análisis

### Requisitos

- Tener instalado R.
- Tener instalado RStudio.
- Contar con conexión a internet para descargar los
  paquetes y los límites geográficos de GADM.

### Paso 1. Descargar el repositorio

Clonar el repositorio mediante GitHub Desktop o descargarlo
desde la opción **Code > Download ZIP**.

También se puede utilizar el siguiente comando:

```bash
git clone https://github.com/AdautoValery13/analisis-enaho-junin-2025.git
```

### Paso 2. Descargar los microdatos

Descargar el módulo 500 de la ENAHO 2025 desde el
[Portal de Microdatos del INEI](https://proyectos.inei.gob.pe/microdatos/).

El archivo `Enaho01a-2025-500.sav` no se encuentra incluido
en el repositorio debido a las restricciones de tamaño
de GitHub.

Colocar ambas bases de datos en la carpeta `data`:

```text
data/
├── Enaho01a-2025-500.sav
└── Sumaria-2025.sav
```

### Paso 3. Instalar los paquetes

Ejecutar en la consola de RStudio:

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

### Paso 4. Configurar el directorio de trabajo

Abrir el archivo:

`scripts/EDA_JUNIN_2025.R`

Modificar la ruta de la función `setwd()` al inicio del
script, indicando la ubicación de la carpeta `data`
en la computadora donde se realizará el análisis.

Por ejemplo:

```r
setwd("D:/analisis-enaho-junin-2025/data")
```

La ruta debe adaptarse a la ubicación real del proyecto.

### Paso 5. Ejecutar el código

Ejecutar el script completo en RStudio mediante
la opción **Source**.

El código generará las tablas estadísticas en la carpeta
`data` y las visualizaciones en la carpeta `figures`.

## 14. Alcances y limitaciones

El análisis es de carácter descriptivo y exploratorio.
Los resultados no establecen relaciones de causalidad.

La integración de los módulos conserva registros
individuales vinculados a características del hogar,
por lo que el número de observaciones no equivale al
número de hogares únicos.

Los resultados no incorporan factores de expansión.
Por tanto, los porcentajes presentados corresponden
a las observaciones analizadas y no constituyen
estimaciones oficiales de pobreza poblacional o provincial.

Algunas visualizaciones utilizan límites percentilares
para facilitar la representación gráfica de los datos.

## 15. Referencias y recursos

- [Instituto Nacional de Estadística e Informática](https://www.inei.gob.pe/)
- [Portal de Microdatos del INEI](https://proyectos.inei.gob.pe/microdatos/)
- [The R Project for Statistical Computing](https://www.r-project.org/)
- [RStudio](https://posit.co/)
- [Tidyverse](https://www.tidyverse.org/)
- [Documentación de ggplot2](https://ggplot2.tidyverse.org/)
- [GADM – Global Administrative Areas](https://gadm.org/)

---

**Universidad Nacional del Centro del Perú**

Facultad de Economía | Evaluación Final – Módulo IV

Proyecto académico desarrollado con RStudio, 2026.
