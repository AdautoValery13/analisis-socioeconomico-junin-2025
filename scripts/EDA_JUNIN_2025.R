# ============================================================
# PROYECTO FINAL - ANÁLISIS EXPLORATORIO DE DATOS (EDA)
# Base de datos: ENAHO 2025 - Módulos 5 y 34 - INEI
# Autores: ADAUTO CUAREZ VALERY JADYRA - TAIPE MATAMOROS ALVIN AUGUSTO - VALERO TAIPE VICTOR MANUEL
# Título: Análisis Socioeconómico de los Hogares de Junín, 2025
# ============================================================

# 1. CONFIGURACIÓN INICIAL
rm(list = ls())
gc()
setwd("C:/Users/ManuelVT/Desktop/INFORMATICA/MODUO IV/EVALUACIÓN FINAL MODULO IV - R.STUDIO/analisis-enaho-junin-2025/data")

library(haven)
library(tidyverse)
library(patchwork)
library(scales)

print("=== ARCHIVOS DISPONIBLES ===")
list.files()

# ============================================================
# 2. IMPORTAR DATOS DE ENAHO 2025 (.DTA)
modulo5 <- read_sav("Enaho01a-2025-500.sav")
sumaria <- read_sav("Sumaria-2025.sav")

names(modulo5) <- toupper(names(modulo5))
names(sumaria) <- toupper(names(sumaria))

print(paste("Módulo 5:", dim(modulo5)[1], "filas y", dim(modulo5)[2], "columnas"))
print(paste("Sumaria:", dim(sumaria)[1], "filas y", dim(sumaria)[2], "columnas"))

# ============================================================
# 3. IDENTIFICACIÓN DE VARIABLES CLAVE
grep("conglome|vivienda|hogar", names(modulo5), value = TRUE, ignore.case = TRUE)
grep("ubigeo|pobreza|linea|gashog|inghog", names(sumaria), value = TRUE, ignore.case = TRUE)

# ============================================================
# 4. CREAR IDENTIFICADOR ÚNICO PARA CADA HOGAR
modulo5 <- modulo5 %>% mutate(ID_HOGAR = paste(CONGLOME, VIVIENDA, HOGAR, sep = "_"))
sumaria <- sumaria %>% mutate(ID_HOGAR = paste(CONGLOME, VIVIENDA, HOGAR, sep = "_"))

print(paste("IDs que coinciden:", length(intersect(unique(modulo5$ID_HOGAR), unique(sumaria$ID_HOGAR)))))

# ============================================================
# 5. UNIR BASES DE DATOS
datos_completos <- modulo5 %>% left_join(sumaria, by = "ID_HOGAR")

# ============================================================
# 6. FILTRAR DATOS DE LA REGIÓN JUNÍN (CÓDIGO 12)
datos_completos <- datos_completos %>%
  mutate(DEPARTAMENTO = substr(as.character(UBIGEO.x), 1, 2))

junin <- datos_completos %>% filter(DEPARTAMENTO == "12")
print(paste("Observaciones de Junín:", dim(junin)[1], "filas"))

# ============================================================
# 7. SELECCIÓN DE VARIABLES PARA ANÁLISIS
eda_junin <- junin %>%
  select(
    ID_HOGAR, CONGLOME.x, VIVIENDA.x, HOGAR.x, UBIGEO.x, DEPARTAMENTO,
    MIEPERHO, PERCEPHO, INGHOG1D, GASHOG1D,
    POBREZA, LINEA, LINEAV, POBREZAV, FACTOR07,
    P204, P205, P207, P208A, P209, P301A,
    INGMO1HD, INGMO2HD, INGHOG2D
  )

glimpse(eda_junin)

# ============================================================
# 8. CREACIÓN DE NUEVAS VARIABLES DERIVADAS
eda_junin <- eda_junin %>%
  mutate(
    INGRESO_PCAPITA = as.numeric(INGHOG1D) / as.numeric(MIEPERHO),
    GASTO_PCAPITA = as.numeric(GASHOG1D) / as.numeric(MIEPERHO),
    LOG_INGRESO = log(INGRESO_PCAPITA + 1),
    POBREZA_CATEGORIA = case_when(
      as.numeric(POBREZA) == 3 ~ "No pobre",
      as.numeric(POBREZA) == 2 ~ "Pobre",
      as.numeric(POBREZA) == 1 ~ "Pobre extremo",
      TRUE ~ "Sin información"
    ),
    SEXO_CATEGORIA = case_when(
      as.numeric(P207) == 1 ~ "Hombre",
      as.numeric(P207) == 2 ~ "Mujer",
      TRUE ~ "Sin información"
    ),
    COD_PROV = substr(sprintf("%06d", as.numeric(UBIGEO.x)), 1, 4),
    PROVINCIA = case_when(
      COD_PROV == "1201" ~ "Huancayo",
      COD_PROV == "1202" ~ "Concepción",
      COD_PROV == "1203" ~ "Chanchamayo",
      COD_PROV == "1204" ~ "Jauja",
      COD_PROV == "1205" ~ "Junín",
      COD_PROV == "1206" ~ "Satipo",
      COD_PROV == "1207" ~ "Tarma",
      COD_PROV == "1208" ~ "Yauli",
      COD_PROV == "1209" ~ "Chupaca",
      TRUE ~ "Otra"
    ),
    TAMANO_HOGAR = case_when(
      as.numeric(MIEPERHO) <= 2 ~ "Pequeño (1-2)",
      as.numeric(MIEPERHO) <= 4 ~ "Mediano (3-4)",
      as.numeric(MIEPERHO) <= 6 ~ "Grande (5-6)",
      as.numeric(MIEPERHO) > 6 ~ "Muy grande (7+)"
    )
  )

eda_analisis <- eda_junin %>% filter(!is.na(INGRESO_PCAPITA), !is.na(POBREZA))

# ============================================================
# 9. ESTADÍSTICAS DESCRIPTIVAS Y TABLAS CSV
tabla_pobreza <- eda_analisis %>%
  group_by(POBREZA_CATEGORIA) %>%
  summarise(N = n(), Porcentaje = round(n() / nrow(eda_analisis) * 100, 2),
            Ingreso_pc_promedio = mean(INGRESO_PCAPITA, na.rm = TRUE),
            Gasto_pc_promedio = mean(GASTO_PCAPITA, na.rm = TRUE))
print(tabla_pobreza)

tabla_provincia <- eda_analisis %>%
  filter(PROVINCIA != "Otra") %>%
  group_by(PROVINCIA) %>%
  summarise(Hogares = n(),
            Tasa_Pobreza = round(mean(as.numeric(POBREZA) %in% c(1, 2), na.rm = TRUE) * 100, 1),
            Ingreso_Promedio = round(mean(INGRESO_PCAPITA, na.rm = TRUE), 0)) %>%
  arrange(desc(Tasa_Pobreza))
print(tabla_provincia)

write.csv(tabla_pobreza, "tabla_pobreza_2025.csv", row.names = FALSE)
write.csv(tabla_provincia, "tabla_provincias_junin_2025.csv", row.names = FALSE)

# ============================================================
# 10. VISUALIZACIÓN DE DATOS (GRÁFICOS 1 AL 3)

# GRÁFICO 1: HISTOGRAMA + DENSIDAD
media_ingreso <- mean(eda_analisis$INGRESO_PCAPITA, na.rm = TRUE)
mediana_ingreso <- median(eda_analisis$INGRESO_PCAPITA, na.rm = TRUE)
limite_ingreso <- quantile(eda_analisis$INGRESO_PCAPITA, 0.95, na.rm = TRUE)

grafico1 <- ggplot(eda_analisis, aes(x = INGRESO_PCAPITA)) +
  geom_histogram(aes(y = after_stat(density)), bins = 40, fill = "#2E86AB", color = "white", alpha = 0.7, na.rm = TRUE) +
  geom_density(color = "#1B4965", fill = "#2E86AB", alpha = 0.2, linewidth = 1, na.rm = TRUE) +
  geom_vline(aes(xintercept = media_ingreso), color = "#A23B72", linetype = "dashed", linewidth = 1.2) +
  geom_vline(aes(xintercept = mediana_ingreso), color = "#F18F01", linetype = "dotted", linewidth = 1.2) +
  scale_x_continuous(labels = scales::comma, limits = c(0, limite_ingreso)) +
  labs(title = "1. Distribución y Densidad del Ingreso Per Cápita en Junín",
       subtitle = paste0("Media: S/. ", round(media_ingreso, 0), " | Mediana: S/. ", round(mediana_ingreso, 0)),
       x = "Ingreso per cápita anual (S/.)", y = "Densidad",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"))
print(grafico1)

# ============================================================
# GRÁFICO 2: DISPERSIÓN + REGRESIÓN POR FACETAS
correlacion <- cor(eda_analisis$INGRESO_PCAPITA, eda_analisis$GASTO_PCAPITA, use = "complete.obs")
limite_x <- quantile(eda_analisis$INGRESO_PCAPITA, 0.95, na.rm = TRUE)
limite_y <- quantile(eda_analisis$GASTO_PCAPITA, 0.95, na.rm = TRUE)

grafico2 <- eda_analisis %>%
  filter(POBREZA_CATEGORIA != "Sin información", INGRESO_PCAPITA <= limite_x, GASTO_PCAPITA <= limite_y) %>%
  ggplot(aes(x = INGRESO_PCAPITA, y = GASTO_PCAPITA, color = POBREZA_CATEGORIA)) +
  geom_point(alpha = 0.3, size = 1.5, na.rm = TRUE) +
  geom_smooth(method = "lm", color = "#2C3E50", se = TRUE, alpha = 0.2, na.rm = TRUE) +
  geom_abline(intercept = 0, slope = 1, linetype = "dashed", color = "gray50", alpha = 0.6) +
  facet_wrap(~POBREZA_CATEGORIA, scales = "free") +
  scale_x_continuous(labels = scales::comma) + scale_y_continuous(labels = scales::comma) +
  scale_color_manual(values = c("No pobre" = "#1B4965", "Pobre" = "#2E86AB", "Pobre extremo" = "#A23B72")) +
  labs(title = "2. Relación Ingreso vs. Gasto Per Cápita por Pobreza",
       subtitle = paste0("Correlación: r = ", round(correlacion, 3), " | R² = ", round(correlacion^2, 3)),
       x = "Ingreso per cápita anual (S/.)", y = "Gasto per cápita anual (S/.)",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"), legend.position = "none")
print(grafico2)

# ============================================================
# GRÁFICO 3: VIOLÍN + BOXPLOT + PROMEDIO POR TAMAÑO DE HOGAR
limite_boxplot <- quantile(eda_analisis$INGRESO_PCAPITA, 0.90, na.rm = TRUE)
eda_analisis <- eda_analisis %>%
  mutate(TAMANO_HOGAR = factor(TAMANO_HOGAR, levels = c("Pequeño (1-2)", "Mediano (3-4)", "Grande (5-6)", "Muy grande (7+)")))

grafico3 <- eda_analisis %>%
  filter(!is.na(TAMANO_HOGAR)) %>%
  ggplot(aes(x = TAMANO_HOGAR, y = INGRESO_PCAPITA, fill = TAMANO_HOGAR)) +
  geom_violin(alpha = 0.35, trim = FALSE, na.rm = TRUE) +
  geom_boxplot(width = 0.25, alpha = 0.8, outlier.shape = NA, na.rm = TRUE) +
  stat_summary(fun = mean, geom = "point", shape = 18, size = 4, color = "#A23B72", na.rm = TRUE) +
  scale_y_continuous(labels = scales::comma, limits = c(0, limite_boxplot)) +
  scale_fill_brewer(palette = "Blues") +
  labs(title = "3. Ingreso Per Cápita según Tamaño del Hogar en Junín",
       subtitle = "Densidad (violín), mediana (caja) y promedio (rombo rosa)",
       x = "Tamaño del Hogar", y = "Ingreso per cápita anual (S/.)",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"), legend.position = "none")
print(grafico3)

# ============================================================
# GRÁFICO 4: BARRAS REORDENADAS SEGÚN POBREZA
estadisticas_pobreza <- eda_analisis %>%
  filter(POBREZA_CATEGORIA != "Sin información") %>%
  group_by(POBREZA_CATEGORIA) %>%
  summarise(N = n(), Media = mean(INGRESO_PCAPITA, na.rm = TRUE), .groups = 'drop')

grafico4 <- ggplot(estadisticas_pobreza, aes(x = reorder(POBREZA_CATEGORIA, -Media), y = Media, fill = POBREZA_CATEGORIA)) +
  geom_col(alpha = 0.85, width = 0.65) +
  geom_text(aes(label = paste0("S/. ", format(round(Media, 0), big.mark = ","))), vjust = -0.5, size = 4.5, fontface = "bold") +
  geom_text(aes(label = paste0("n = ", N)), vjust = 1.6, size = 3.8, color = "white", fontface = "bold") +
  scale_y_continuous(labels = scales::comma, expand = expansion(mult = c(0, 0.15))) +
  scale_fill_manual(values = c("No pobre" = "#1B4965", "Pobre" = "#2E86AB", "Pobre extremo" = "#A23B72")) +
  labs(title = "4. Priorización: Ingreso Per Cápita según Pobreza",
       subtitle = "Brecha crítica entre hogares no pobres y pobres extremos",
       x = "Condición de Pobreza", y = "Ingreso per cápita anual promedio (S/.)",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"), legend.position = "none")
print(grafico4)

# ============================================================
# GRÁFICO 5: BRECHA POR SEXO (P207) Y POBREZA
limite_sexo <- quantile(eda_analisis$INGRESO_PCAPITA, 0.90, na.rm = TRUE)

grafico5 <- eda_analisis %>%
  filter(SEXO_CATEGORIA != "Sin información", POBREZA_CATEGORIA != "Sin información") %>%
  ggplot(aes(x = POBREZA_CATEGORIA, y = INGRESO_PCAPITA, fill = SEXO_CATEGORIA)) +
  geom_jitter(aes(color = SEXO_CATEGORIA), alpha = 0.25, size = 1.2, 
              position = position_jitterdodge(jitter.width = 0.2, dodge.width = 0.75)) +
  geom_boxplot(alpha = 0.75, outlier.shape = NA, width = 0.65) +
  scale_y_continuous(labels = scales::comma, limits = c(0, limite_sexo)) +
  scale_fill_manual(values = c("Hombre" = "#1B4965", "Mujer" = "#A23B72")) +
  scale_color_manual(values = c("Hombre" = "#1B4965", "Mujer" = "#A23B72")) +
  labs(title = "5. Brecha de Ingreso Per Cápita por Sexo y Pobreza",
       subtitle = "Comparación entre hombres y mujeres en la Región Junín (ENAHO 2025)",
       x = "Condición de Pobreza", y = "Ingreso per cápita anual (S/.)", fill = "Sexo", color = "Sexo",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"), legend.position = "top")
print(grafico5)

# ============================================================
# GRÁFICO 6: INCIDENCIA DE POBREZA POR PROVINCIA DE JUNÍN
grafico6 <- ggplot(tabla_provincia, aes(x = reorder(PROVINCIA, Tasa_Pobreza), y = Tasa_Pobreza, fill = Tasa_Pobreza)) +
  geom_col(width = 0.65, alpha = 0.9) +
  geom_text(aes(label = paste0(Tasa_Pobreza, "% (S/. ", format(Ingreso_Promedio, big.mark = ","), ")")),
            hjust = -0.1, size = 3.8, fontface = "bold", color = "#2C3E50") +
  coord_flip() +
  scale_y_continuous(limits = c(0, max(tabla_provincia$Tasa_Pobreza) * 1.35)) +
  scale_fill_gradient(low = "#2E86AB", high = "#A23B72") +
  labs(title = "6. Mapa Territorial: Tasa de Pobreza por Provincia en Junín",
       subtitle = "Porcentaje de hogares en pobreza e ingreso per cápita promedio (2025)",
       x = "Provincia de la Región Junín", y = "Porcentaje de hogares en pobreza (%)",
       caption = "Fuente: INEI - ENAHO 2025 | Autores: Adauto, Taipe & Valero") +
  theme_minimal() + theme(plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965"), legend.position = "none")
print(grafico6)

# ============================================================
# GRÁFICO 7: MAPA COROPLÉTICO GEOGRÁFICO DE LAS PROVINCIAS DE JUNÍN
library(sf)
library(geodata)
library(ggrepel)

# 1. Descargar límites provinciales de Perú (Nivel 2 = Provincias) y filtrar Junín
peru_prov <- gadm(country = "PER", level = 2, path = tempdir())
junin_mapa <- st_as_sf(peru_prov) %>%
  filter(NAME_1 == "Junín") %>%
  mutate(PROVINCIA_NORM = iconv(NAME_2, from = "UTF-8", to = "ASCII//TRANSLIT"))

# 2. Preparar los datos de pobreza por provincia normalizando tildes
datos_mapa <- tabla_provincia %>%
  mutate(PROVINCIA_NORM = iconv(PROVINCIA, from = "UTF-8", to = "ASCII//TRANSLIT"))

# 3. Unir el mapa geográfico con tus datos reales de la ENAHO 2025
junin_mapa_datos <- junin_mapa %>%
  left_join(datos_mapa, by = "PROVINCIA_NORM")

# 4. Calcular centroides para fijar las etiquetas sin que se muevan
centroides <- st_centroid(junin_mapa_datos)
coords <- st_coordinates(centroides)
junin_mapa_datos$lon <- coords[, 1]
junin_mapa_datos$lat <- coords[, 2]

# 5. Graficar mapa con degradado continuo y etiquetas fijas (seed = 123)
grafico7 <- ggplot(junin_mapa_datos) +
  geom_sf(aes(fill = Tasa_Pobreza), color = "gray25", linewidth = 0.6) +
  geom_label_repel(
    aes(x = lon, y = lat, label = paste0(PROVINCIA, " (", Tasa_Pobreza, "%)")),
    size = 3.0,
    fontface = "bold",
    fill = alpha("white", 0.9),
    color = "#1B4965",
    box.padding = 0.45,
    point.padding = 0.25,
    segment.color = "gray30",
    segment.size = 0.5,
    seed = 123,
    max.overlaps = Inf
  ) +
  scale_fill_gradient(
    low = "#FDE0DD",
    high = "#7A0177",
    limits = c(4, 23),
    name = "Tasa de Pobreza (%)"
  ) +
  labs(
    title = "Junín — Incidencia de Pobreza por Provincia (ENAHO 2025)",
    subtitle = "Porcentaje de hogares en condición de pobreza según microdatos del INEI",
    caption = "Fuente: INEI - ENAHO 2025 & GADM | Autores: Adauto, Taipe & Valero"
  ) +
  theme_void() +
  theme(
    plot.title = element_text(size = 14, face = "bold", hjust = 0.5, color = "#1B4965", margin = margin(t = 10, b = 5)),
    plot.subtitle = element_text(size = 10, hjust = 0.5, color = "#4A4A4A", margin = margin(b = 10)),
    plot.caption = element_text(size = 8.5, hjust = 0.95, color = "#6C6C6C", face = "italic", margin = margin(t = 10, b = 5)),
    legend.position = "right",
    plot.background = element_rect(fill = "white", color = NA)
  )

print(grafico7)

# ============================================================
# 11. GUARDAR TODOS LOS GRÁFICOS Y COLLAGE FINAL
ggsave("../figures/grafico_01_ingreso_percapita_2025.png", plot = grafico1, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_02_ingreso_vs_gasto_2025.png", plot = grafico2, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_03_tamano_hogar_2025.png", plot = grafico3, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_04_pobreza_priorizacion_2025.png", plot = grafico4, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_05_brecha_sexo_pobreza_2025.png", plot = grafico5, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_06_provincias_junin_2025.png", plot = grafico6, width = 10, height = 7, dpi = 300)
ggsave("../figures/grafico_07_mapa_geografico_junin_2025.png", plot = grafico7, width = 11, height = 7.5, dpi = 300)

# Collage con los 6 gráficos estadísticos a la izquierda y el mapa de Junín a la derecha
collage_final <- ((grafico1 + grafico2) / (grafico3 + grafico4) / (grafico5 + grafico6) | grafico7) +
  plot_layout(widths = c(2, 1.3)) +
  plot_annotation(
    title = "Análisis Socioeconómico Integral de los Hogares de Junín - ENAHO 2025",
    subtitle = "Distribución de ingresos, gasto, brechas demográficas e incidencia territorial por provincia",
    caption = "Autores: ADAUTO CUAREZ VALERY JADYRA - TAIPE MATAMOROS ALVIN AUGUSTO - VALERO TAIPE VICTOR MANUEL | Fuente: INEI - ENAHO 2025",
    theme = theme(
      plot.title = element_text(size = 18, face = "bold", hjust = 0.5, color = "#1B4965"),
      plot.subtitle = element_text(size = 12, hjust = 0.5, color = "#4A4A4A"),
      plot.caption = element_text(size = 10, hjust = 1, color = "#6C6C6C", face = "italic")
    )
  )

ggsave("../figures/collage_7_graficos_junin_2025.png", plot = collage_final, width = 20, height = 14, dpi = 300)

print("=== ARCHIVOS PNG GUARDADOS EN TAREA FINAL ===")
list.files(pattern = "\\.png$")
print("¡Todos los 7 gráficos y el collage se guardaron exitosamente!")