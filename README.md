# Étude de l'Avantage à Domicile dans le Football Européen / Study of Home Advantage in European Football

## Français

### Description du Projet
Ce projet étudie l'évolution de l'avantage à domicile dans les 5 grands championnats de football européens (Angleterre - Premier League, France - Ligue 1, Allemagne - Bundesliga, Italie - Serie A, Espagne - La Liga) sur une période de 10 saisons (de 2015-2016 à 2024-2025). L'objectif principal est de mesurer l'impact des huis clos imposés pendant la pandémie de COVID-19 et de comparer l'effet du public sur les résultats des matchs, les tirs cadrés, les fautes et les cartons.

### Source des Données
Les données proviennent du site [football-data.co.uk](https://www.football-data.co.uk/), un dépôt public de statistiques de football.

### Structure du Projet
```text
Home-Advantage-Study/
├── .gitignore                      # Fichiers et dossiers ignorés par Git
├── Home-Advantage-Study.Rproj      # Fichier projet RStudio
├── README.md                       # Documentation du projet
├── R/                              # Scripts R
│   ├── 01_download_clean.R         # Téléchargement et nettoyage des données
│   ├── 02_eda_plots.R              # Analyse exploratoire et graphiques
│   ├── 03_statistical_inference.R  # Modélisation et inférence statistique
│   └── run_all.R                   # Script maître pour exécuter l'ensemble de la chaîne
├── data/                           # Données du projet
│   ├── raw/                        # Fichiers CSV bruts téléchargés
│   └── clean/                      # Données nettoyées et transformées (.rds et .csv)
└── figures/                        # Graphiques générés en PNG et PDF haute résolution
```

### Instructions d'Exécution
Pour exécuter l'ensemble du projet en une seule commande, lancez le script maître `R/run_all.R` depuis R / RStudio ou votre terminal :

```r
source("R/run_all.R")
```

Les scripts individuels peuvent également être exécutés séquentiellement :
1. `R/01_download_clean.R` : Télécharge les fichiers bruts dans `data/raw/` et génère les fichiers nettoyés dans `data/clean/`.
2. `R/02_eda_plots.R` : Génère les graphiques d'analyse exploratoire dans `figures/`.
3. `R/03_statistical_inference.R` : Réalise les tests et modèles statistiques.

### Utilisation de l'IA (Disclosure)
Ce projet a été initialisé, structuré et codé avec l'assistance de Claude Code (Anthropic Opus 5.5). L'IA a été utilisée pour l'automatisation du téléchargement des données, le nettoyage via le `tidyverse`, la génération de graphiques `ggplot2` et l'écriture des tests d'inférence statistique.

---

## English

### Project Overview
This project investigates the evolution of home advantage across Europe's top 5 football leagues (Premier League, Ligue 1, Bundesliga, Serie A, La Liga) over 10 seasons (2015-2016 to 2024-2025). The primary goal is to analyze the impact of closed-door matches (huis clos) during the COVID-19 pandemic and evaluate the influence of crowd presence on match outcomes, shots on target, fouls, and disciplinary actions.

### Data Source
Data is sourced from [football-data.co.uk](https://www.football-data.co.uk/), a public repository for football historical data and statistics.

### Directory Structure
```text
Home-Advantage-Study/
├── .gitignore                      # Git ignore file
├── Home-Advantage-Study.Rproj      # RStudio project file
├── README.md                       # Project documentation
├── R/                              # R scripts
│   ├── 01_download_clean.R         # Data downloading & cleaning
│   ├── 02_eda_plots.R              # Exploratory data analysis & plots
│   ├── 03_statistical_inference.R  # Statistical modeling & inference
│   └── run_all.R                   # Master script running the entire pipeline
├── data/                           # Project datasets
│   ├── raw/                        # Raw downloaded CSV files
│   └── clean/                      # Cleaned and processed data (.rds & .csv)
└── figures/                        # High-resolution PNG and PDF exported figures
```

### How to Run
To run the entire pipeline at once, execute the master script `R/run_all.R` from R / RStudio or terminal:

```r
source("R/run_all.R")
```

You can also run the scripts step-by-step:
1. `R/01_download_clean.R`: Downloads raw CSVs to `data/raw/` and outputs processed data to `data/clean/`.
2. `R/02_eda_plots.R`: Exports exploratory data visualization charts to `figures/`.
3. `R/03_statistical_inference.R`: Conducts statistical tests and regression modeling.

### AI Disclosure
This project was initialized, structured, and implemented with assistance from Claude Code (Anthropic Opus 5.5). AI was leveraged for data pipeline automation, tidyverse-based data manipulation, ggplot2 visualization design, and statistical inference modeling.
