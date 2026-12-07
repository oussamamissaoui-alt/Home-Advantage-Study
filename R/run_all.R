# ==============================================================================
# run_all.R : Script Maître d'Exécution du Projet
# ==============================================================================

# Chronométrage global
start_time <- Sys.time()

cat("==============================================================================\n")
cat("DÉMARRAGE DU PIPELINE COMPLET : Étude de l'Avantage à Domicile (Football)\n")
cat("==============================================================================\n\n")

# 1. Téléchargement et Nettoyage
cat(">>> Étape 1 / 3 : Téléchargement et nettoyage des données (01_download_clean.R)\n")
source("R/01_download_clean.R", encoding = "UTF-8")

cat("\n------------------------------------------------------------------------------\n")

# 2. Analyse Exploratoire et Graphiques
cat(">>> Étape 2 / 3 : Génération des graphiques exploratoires (02_eda_plots.R)\n")
source("R/02_eda_plots.R", encoding = "UTF-8")

cat("\n------------------------------------------------------------------------------\n")

# 3. Inférence Statistique et Modélisation
cat(">>> Étape 3 / 3 : Inférence statistique et modélisation (03_statistical_inference.R)\n")
source("R/04_export_latex_macros.R", encoding = "UTF-8")
source("R/03_statistical_inference.R", encoding = "UTF-8")
source("R/04_export_latex_macros.R", encoding = "UTF-8")

end_time <- Sys.time()
execution_time <- end_time - start_time

cat("\n==============================================================================\n")
cat(sprintf("PIPELINE TERMINÉ AVEC SUCCÈS en %.2s secondes.\n", as.character(execution_time)))
cat("Tous les fichiers de données, graphiques et rapports ont été générés.\n")
cat("==============================================================================\n")
