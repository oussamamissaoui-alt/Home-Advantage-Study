# ==============================================================================
# 03_statistical_inference.R : Modélisation et Inférence Statistique
# ==============================================================================

library(dplyr); library(tidyr); library(readr); library(purrr); library(stringr); library(ggplot2); library(lubridate)

# Chargement des données propres
df <- readRDS("data/clean/football_clean.rds")

cat("--- Exécution des tests statistiques et modèles d'inférence ---\n")

# 1. Test du Chi-deux d'indépendance : Victoire à domicile vs Période
cat("\n[1] Test du Chi-deux : Victoire à domicile selon la période\n")
contingency_table <- table(df$Periode, df$home_win)
print(contingency_table)

chisq_res <- chisq.test(contingency_table)
print(chisq_res)


# 2. ANOVA et Test de Kruskal-Wallis sur la différence de buts selon la période
cat("\n[2] Analyse de la différence de buts selon la période\n")
anova_model <- aov(goal_diff ~ Periode, data = df)
print(summary(anova_model))


# 3. Modèle de Régression Logistique : Facteurs prédictifs de la victoire à domicile
cat("\n[3] Régression Logistique : Modélisation de home_win\n")
# On prépare un modèle incluant la période et les différences de tirs / cartons / fautes
df_model <- df %>%
  filter(!is.na(Periode), !is.na(sot_diff), !is.na(yellow_diff), !is.na(foul_diff))

logit_model <- glm(home_win ~ Periode + sot_diff + yellow_diff + foul_diff,
                   data = df_model,
                   family = binomial(link = "logit"))

print(summary(logit_model))

# Extraction des Odds Ratios
odds_ratios <- exp(coef(logit_model))
conf_int <- exp(confint(logit_model))
or_table <- cbind(OddsRatio = odds_ratios, conf_int)
cat("\nOdds Ratios et Intervalles de Confiance à 95% :\n")
print(or_table)


# 4. Synthèse textuelle des résultats statistiques
cat("\n==============================================================================\n")
cat("SYNTHÈSE DES RÉSULTATS STATISTIQUES\n")
cat("==============================================================================\n")
cat(sprintf("1. Nombre total de matchs analysés pour l'inférence : %d\n", nrow(df_model)))
cat(sprintf("2. P-valeur du Chi-deux (victoire à domicile vs période) : %.5f\n", chisq_res$p.value))
cat(sprintf("3. Effet des huis clos : Le taux de victoire à domicile passe de %.1f%% (pré-COVID) à %.1f%% (huis clos).\n",
            mean(df$home_win[df$Periode == "1. Pré-COVID (2015-2019)"], na.rm=TRUE)*100,
            mean(df$home_win[df$Periode == "2. Huis clos (2020-2021)"], na.rm=TRUE)*100))
cat("==============================================================================\n")
