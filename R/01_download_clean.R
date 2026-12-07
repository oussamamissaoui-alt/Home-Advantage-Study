# Cache local : ignore le telechargement si les fichiers CSV existent deja dans data/
# ==============================================================================
# 01_download_clean.R : Téléchargement et Nettoyage des Données Football
# ==============================================================================

library(dplyr); library(tidyr); library(readr); library(purrr); library(stringr); library(ggplot2); library(lubridate)
library(lubridate)
library(readr)

# 1. Définition des paramètres
seasons_short <- c("1516", "1617", "1718", "1819", "1920", "2021", "2122", "2223", "2324", "2425")
leagues <- c("E0", "F1", "D1", "I1", "SP1")

base_url <- "https://www.football-data.co.uk/mmz4281"

# Création des dossiers si nécessaire
dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
dir.create("data/clean", recursive = TRUE, showWarnings = FALSE)

# 2. Téléchargement automatique des fichiers CSV bruts
cat("--- Téléchargement des données depuis football-data.co.uk ---\n")

download_file <- function(season, league) {
  url <- sprintf("%s/%s/%s.csv", base_url, season, league)
  dest_file <- sprintf("data/raw/%s_%s.csv", league, season)

  if (!file.exists(dest_file)) {
    tryCatch({
      download.file(url, destfile = dest_file, mode = "wb", quiet = TRUE)
      cat(sprintf("Téléchargé : %s (%s)\n", league, season))
    }, error = function(e) {
      warning(sprintf("Échec du téléchargement pour %s saison %s : %s\n", league, season, e$message))
    })
  } else {
    cat(sprintf("Déjà présent : %s (%s)\n", league, season))
  }
}

# Boucle sur toutes les combinaisons ligues / saisons
for (s in seasons_short) {
  for (l in leagues) {
    download_file(s, l)
  }
}

# 3. Importation, harmonisation et nettoyage des données
cat("\n--- Harmonisation et nettoyage des données ---\n")

raw_files <- list.files("data/raw", pattern = "\\.csv$", full.names = TRUE)

read_and_clean_match <- function(file_path) {
  # Lecture initiale en character pour éviter les problèmes de typage initial dus aux variations de colonnes
  df <- read_csv(file_path, col_types = cols(.default = col_character()), show_col_types = FALSE)

  if (nrow(df) == 0) return(NULL)

  # Vérification et sélection des colonnes requises (en gérant les variations de casse possibles)
  col_names <- names(df)

  find_col <- function(candidates) {
    match <- candidates[candidates %in% col_names]
    if (length(match) > 0) return(match[1])
    # Recherche insensible à la casse
    match_ci <- candidates[tolower(candidates) %in% tolower(col_names)]
    if (length(match_ci) > 0) return(col_names[tolower(col_names) == tolower(match_ci[1])][1])
    return(NA_character_)
  }

  c_div <- find_col(c("Div", "Division"))
  c_date <- find_col(c("Date"))
  c_hometeam <- find_col(c("HomeTeam", "Home"))
  c_awayteam <- find_col(c("AwayTeam", "Away"))
  c_fthg <- find_col(c("FTHG", "HG"))
  c_ftag <- find_col(c("FTAG", "AG"))
  c_ftr <- find_col(c("FTR", "Res"))
  c_hst <- find_col(c("HST"))
  c_ast <- find_col(c("AST"))
  c_hf <- find_col(c("HF"))
  c_af <- find_col(c("AF"))
  c_hy <- find_col(c("HY"))
  c_ay <- find_col(c("AY"))

  # Construction d'un tibble standardisé
  res <- tibble(
    Div = if(!is.na(c_div)) df[[c_div]] else NA_character_,
    Date_raw = if(!is.na(c_date)) df[[c_date]] else NA_character_,
    HomeTeam = if(!is.na(c_hometeam)) df[[c_hometeam]] else NA_character_,
    AwayTeam = if(!is.na(c_awayteam)) df[[c_awayteam]] else NA_character_,
    FTHG = if(!is.na(c_fthg)) suppressWarnings(as.numeric(df[[c_fthg]])) else NA_real_,
    FTAG = if(!is.na(c_ftag)) suppressWarnings(as.numeric(df[[c_ftag]])) else NA_real_,
    FTR = if(!is.na(c_ftr)) df[[c_ftr]] else NA_character_,
    HST = if(!is.na(c_hst)) suppressWarnings(as.numeric(df[[c_hst]])) else NA_real_,
    AST = if(!is.na(c_ast)) suppressWarnings(as.numeric(df[[c_ast]])) else NA_real_,
    HF = if(!is.na(c_hf)) suppressWarnings(as.numeric(df[[c_hf]])) else NA_real_,
    AF = if(!is.na(c_af)) suppressWarnings(as.numeric(df[[c_af]])) else NA_real_,
    HY = if(!is.na(c_hy)) suppressWarnings(as.numeric(df[[c_hy]])) else NA_real_,
    AY = if(!is.na(c_ay)) suppressWarnings(as.numeric(df[[c_ay]])) else NA_real_
  )

  # Extraction de la saison depuis le nom de fichier ou contenu
  file_basename <- basename(file_path)
  season_code <- str_extract(file_basename, "[0-9]{4}")
  if(!is.na(season_code)) {
    s1 <- substr(season_code, 1, 2)
    s2 <- substr(season_code, 3, 4)
    res <- res %>% mutate(Season = sprintf("20%s-20%s", s1, s2))
  } else {
    res <- res %>% mutate(Season = NA_character_)
  }

  return(res)
}

df_list <- map(raw_files, read_and_clean_match)
df_raw_combined <- bind_rows(df_list)

# Parsing des dates (football-data utilise souvent format DD/MM/YY ou DD/MM/YYYY)
df_clean <- df_raw_combined %>%
  mutate(
    Date = case_when(
      grepl("^\\d{1,2}/\\d{1,2}/\\d{2,4}$", Date_raw) ~ dmy(Date_raw),
      grepl("^\\d{1,2}-\\d{1,2}-\\d{2,4}$", Date_raw) ~ dmy(Date_raw),
      TRUE ~ ymd(Date_raw)
    )
  ) %>%
  filter(!is.na(Date), !is.na(HomeTeam), !is.na(AwayTeam))

# 4. Création de la variable "Periode"
# Définitions :
# - "1. Pré-COVID (2015-2019)" : matchs avant mars 2020 (saisons 15-16, 16-17, 17-18, 18-19, et début 19-20)
# - "2. Huis clos (2020-2021)" : matchs à partir du 1er mars 2020 de la saison 19-20 + toute la saison 20-21
# - "3. Post-COVID (2021-2025)" : matchs à partir du 1er juillet 2021 (saisons 21-22, 22-23, 23-24, 24-25)

df_clean <- df_clean %>%
  mutate(
    Periode = case_when(
      Date < ymd("2020-03-01") ~ "1. Pré-COVID (2015-2019)",
      Date >= ymd("2020-03-01") & Date < ymd("2021-07-01") ~ "2. Huis clos (2020-2021)",
      Date >= ymd("2021-07-01") ~ "3. Post-COVID (2021-2025)",
      TRUE ~ NA_character_
    ),
    Periode = factor(Periode, levels = c("1. Pré-COVID (2015-2019)", "2. Huis clos (2020-2021)", "3. Post-COVID (2021-2025)"))
  )

# 5. Calcul des indicateurs demandés
df_clean <- df_clean %>%
  mutate(
    home_win = if_else(FTR == "H", 1L, 0L),
    goal_diff = FTHG - FTAG,
    sot_diff = HST - AST,
    yellow_diff = AY - HY,  # Cartons jaunes adverses - domicile (positif si l'adversaire prend plus de cartons)
    foul_diff = AF - HF     # Fautes commises par l'adversaire - domicile
  )

# 6. Bilan précis des lignes et valeurs manquantes (NA)
cat("\n==============================================================================\n")
cat("RAPPORT DE NETTOYAGE DES DONNÉES\n")
cat("==============================================================================\n")
cat(sprintf("Nombre total de lignes : %d\n", nrow(df_clean)))
cat(sprintf("Nombre de colonnes : %d\n", ncol(df_clean)))

na_summary <- df_clean %>%
  summarise(across(everything(), ~ sum(is.na(.)))) %>%
  pivot_longer(everything(), names_to = "Variable", values_to = "Nb_NA") %>%
  mutate(Pourcentage_NA = round((Nb_NA / nrow(df_clean)) * 100, 2))

print(na_summary)
cat("==============================================================================\n")

# 7. Sauvegarde des données propres
saveRDS(df_clean, "data/clean/football_clean.rds")
write_csv(df_clean, "data/clean/football_clean.csv")

cat("Fichiers sauvegardés avec succès :\n")
cat(" - data/clean/football_clean.rds\n")
cat(" - data/clean/football_clean.csv\n")
