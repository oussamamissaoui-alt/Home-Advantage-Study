# ==============================================================================
# 02_eda_plots.R : Analyse Exploratoire et Graphiques (ggplot2)
# ==============================================================================

library(dplyr); library(tidyr); library(readr); library(purrr); library(stringr); library(ggplot2); library(lubridate)
library(ggplot2)
library(scales)

# Chargement de la palette / cohérence visuelle
# Style épuré et professionnel
theme_set(
  theme_minimal(base_size = 12) +
    theme(
      plot.title = element_text(face = "bold", size = 14, color = "#1a1a1a", margin = margin(b = 10)),
      plot.subtitle = element_text(size = 10, color = "#666666", margin = margin(b = 15)),
      plot.caption = element_text(size = 8, color = "#888888", hjust = 1, margin = margin(t = 15)),
      legend.position = "bottom",
      panel.grid.minor = element_blank(),
      strip.text = element_text(face = "bold", size = 11)
    )
)

palette_periode <- c(
  "1. Pré-COVID (2015-2019)" = "#2b5c8f",
  "2. Huis clos (2020-2021)" = "#d95f02",
  "3. Post-COVID (2021-2025)" = "#1b9e77"
)

# Chargement des données propres
df <- readRDS("data/clean/football_clean.rds")

dir.create("figures", showWarnings = FALSE)

cat("--- Génération des graphiques exploratoires ---\n")

# 1. Graphique 1 : Évolution du taux de victoire à domicile par période et par ligue
df_win_rate <- df %>%
  group_by(Div, Periode) %>%
  summarise(
    total_matches = n(),
    home_wins = sum(home_win, na.rm = TRUE),
    win_rate = home_wins / total_matches,
    .groups = "drop"
  )

p1 <- ggplot(df_win_rate, aes(x = Div, y = win_rate, fill = Periode)) +
  geom_col(position = position_dodge(width = 0.8), width = 0.7, alpha = 0.9) +
  geom_text(aes(label = percent(win_rate, accuracy = 0.1)),
            position = position_dodge(width = 0.8), vjust = -0.5, size = 3, fontface = "bold") +
  scale_y_continuous(labels = percent_format(accuracy = 1), limits = c(0, 0.6)) +
  scale_fill_manual(values = palette_periode) +
  labs(
    title = "Taux de Victoire à Domicile par Ligue et par Période",
    subtitle = "Comparaison avant, pendant (huis clos) et après la pandémie de COVID-19",
    x = "Championnat (Division)",
    y = "Taux de Victoire à Domicile",
    fill = "Période",
    caption = "Source : football-data.co.uk | Traitement : R"
  )

ggsave("figures/01_home_win_rate_by_league.png", p1, width = 10, height = 6, dpi = 300)
ggsave("figures/01_home_win_rate_by_league.pdf", p1, width = 10, height = 6)


# 2. Graphique 2 : Distribution de la différence de buts (domicile - extérieur) selon la période
p2 <- ggplot(df %>% filter(!is.na(Periode), !is.na(goal_diff)), aes(x = goal_diff, fill = Periode)) +
  geom_density(alpha = 0.5, adjust = 1.2) +
  facet_wrap(~ Periode, ncol = 1) +
  scale_fill_manual(values = palette_periode) +
  xlim(-6, 6) +
  labs(
    title = "Distribution de la Différence de Buts (Domicile - Extérieur)",
    subtitle = "Comparaison de l'écart de buts selon les contextes sanitaires",
    x = "Différence de buts (Buts Domicile - Buts Extérieur)",
    y = "Densité",
    fill = "Période",
    caption = "Source : football-data.co.uk | Traitement : R"
  ) +
  theme(legend.position = "none")

ggsave("figures/02_goal_diff_distribution.png", p2, width = 8, height = 7, dpi = 300)
ggsave("figures/02_goal_diff_distribution.pdf", p2, width = 8, height = 7)


# 3. Graphique 3 : Différence de tirs cadrés (HST - AST) par période
df_sot <- df %>%
  filter(!is.na(Periode), !is.na(sot_diff)) %>%
  group_by(Periode) %>%
  summarise(
    mean_sot_diff = mean(sot_diff, na.rm = TRUE),
    se = sd(sot_diff, na.rm = TRUE) / sqrt(n()),
    ci_lower = mean_sot_diff - 1.96 * se,
    ci_upper = mean_sot_diff + 1.96 * se,
    .groups = "drop"
  )

p3 <- ggplot(df_sot, aes(x = Periode, y = mean_sot_diff, color = Periode)) +
  geom_pointrange(aes(ymin = ci_lower, ymax = ci_upper), size = 1.2, fatten = 4) +
  geom_text(aes(label = round(mean_sot_diff, 2)), vjust = -1.5, fontface = "bold", size = 4) +
  scale_color_manual(values = palette_periode) +
  ylim(0, 1.5) +
  labs(
    title = "Avantage en Tirs Cadrés (Domicile - Extérieur) par Période",
    subtitle = "Moyenne et intervalle de confiance à 95%",
    x = "Période",
    y = "Différence moyenne de tirs cadrés (Dom - Ext)",
    color = "Période",
    caption = "Source : football-data.co.uk | Traitement : R"
  ) +
  theme(legend.position = "none")

ggsave("figures/03_shots_on_target_diff.png", p3, width = 8, height = 5, dpi = 300)
ggsave("figures/03_shots_on_target_diff.pdf", p3, width = 8, height = 5)

# 4. Graphique 4 : Relation entre surplus de cartons jaunes des visiteurs et différence de buts
# yellow_diff = AY - HY (cartons jaunes adverses infligés au domicile)
# Affiche la corrélation entre ce surplus de cartons et le résultat du match (goal_diff)
df_ref <- df %>%
  filter(!is.na(Periode), !is.na(yellow_diff), !is.na(goal_diff))

p4 <- ggplot(df_ref, aes(x = yellow_diff, y = goal_diff, color = Periode)) +
  geom_point(alpha = 0.6, size = 1.2) +
  geom_smooth(method = "lm", se = FALSE, linewidth = 0.8) +
  facet_wrap(~ Periode, ncol = 2) +
  scale_color_manual(values = palette_periode) +
  labs(
    title = "Biais des Arbitres : Supplément de Cartons Jaunes vs Différence de Buts",
    subtitle = "Relation entre yellow_diff (AY - HY) et goal_diff (FTHG - FTAG) par période",
    x = "Supplément de cartons jaunes visiteurs (AY - HY)",
    y = "Différence de buts (FTHG - FTAG)",
    color = "Période",
    caption = "Source : football-data.co.uk | Traitement : R"
  ) +
  theme_minimal(base_size = 11) +
  theme(
    plot.title = element_text(face = "bold", size = 12),
    plot.subtitle = element_text(size = 9),
    legend.position = "bottom"
  )

ggsave("figures/04_referee_bias_vs_goals.png", p4, width = 12, height = 8, dpi = 300)
ggsave("figures/04_referee_bias_vs_goals.pdf", p4, width = 12, height = 8)

cat("Graphiques générés et sauvegardés dans le dossier figures/ avec succès.\n")
