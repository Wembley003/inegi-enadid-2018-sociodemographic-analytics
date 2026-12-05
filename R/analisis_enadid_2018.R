# ==============================================================================
# INEGI · ENADID 2018 Microdata Analysis (TSDem & SMI)
# Author: Wembley Emmanuel Ibarra Tepato
# Weighted sociodemographic tabulations (fac_per / fac_viv) & Population Pyramid
# Official microdata download: https://www.inegi.org.mx/programas/enadid/2018/
# ==============================================================================

library(dplyr)
library(ggplot2)
library(readr)

# 1. Load official ENADID 2018 microdata tables (place CSVs in data/raw/)
# tsdem <- read_csv("data/raw/TSDem.csv")
# smi   <- read_csv("data/raw/SMI.csv")

# 2. Weighted Population Pyramid from TSDem (using fac_viv / fac_per)
build_population_pyramid <- function(tsdem_df) {
  piramide <- tsdem_df %>%
    filter(edad != 99) %>%
    mutate(
      grupo_edad = cut(
        edad,
        breaks = c(seq(0, 85, by = 5), Inf),
        right = FALSE,
        labels = c(paste0(seq(0, 80, by = 5), "-", seq(4, 84, by = 5)), "85+")
      ),
      sexo_lbl = ifelse(sexo == 1, "Hombres", "Mujeres")
    ) %>%
    group_by(grupo_edad, sexo_lbl) %>%
    summarise(poblacion = sum(as.numeric(fac_viv), na.rm = TRUE), .groups = "drop") %>%
    mutate(pob_plot = ifelse(sexo_lbl == "Hombres", -poblacion / 1e6, poblacion / 1e6))

  ggplot(piramide, aes(x = grupo_edad, y = pob_plot, fill = sexo_lbl)) +
    geom_col(width = 0.8) +
    coord_flip() +
    scale_y_continuous(labels = function(x) paste0(abs(x), "M")) +
    scale_fill_manual(values = c("Hombres" = "#1D4ED8", "Mujeres" = "#0F766E")) +
    labs(
      title = "Pirámide Poblacional de México (ENADID 2018)",
      subtitle = "Estimación ponderada con factor de expansión (millones de personas)",
      x = "Grupo quinquenal de edad",
      y = "Población (millones)",
      fill = "Sexo",
      caption = "Fuente: INEGI. Encuesta Nacional de la Dinámica Demográfica (ENADID) 2018."
    ) +
    theme_minimal(base_size = 11)
}

# 3. Weighted Grouping Rule (Never average state percentages!)
# Always compute: sum(numerator) / sum(denominator) within each stratum.
compute_weighted_stratum_rate <- function(state_df) {
  state_df %>%
    mutate(
      estrato = case_when(
        total_mujeres < 150000 ~ "Pequeño (<150k)",
        total_mujeres <= 400000 ~ "Mediano (150k-400k)",
        TRUE ~ "Grande (>400k)"
      )
    ) %>%
    group_by(estrato) %>%
    summarise(
      entidades = n(),
      total_mujeres = sum(total_mujeres, na.rm = TRUE),
      sin_revision = sum(sin_revision, na.rm = TRUE),
      tasa_ponderada_pct = (sin_revision / total_mujeres) * 100,
      .groups = "drop"
    )
}
