# Étude de l'Avantage à Domicile dans le Football Européen (2015-2025) / Study of Home Advantage in European Football

## Français

### Description du Projet
Ce projet étudie l'évolution de l'avantage à domicile dans les 5 grands championnats de football européens (**Premier League**, **Ligue 1**, **Bundesliga**, **Serie A**, **La Liga**) sur une période de 10 saisons (de 2015-2016 à 2024-2025). L'objectif principal est de mesurer l'impact des huis clos imposés pendant la pandémie de COVID-19 et d'analyser l'influence du public sur les résultats, les tirs cadrés, les fautes et les cartons.

### Auteur & Institution
- **Auteur :** Oussama Missaoui
- **Filière :** 1ère année Élèves-Ingénieurs en Statistique & Analyse de l'Information (ESSAI)
- **Dépôt GitHub :** [oussamamissaoui-alt/Home-Advantage-Study](https://github.com/oussamamissaoui-alt/Home-Advantage-Study)

### Résultats Clés (18 009 matchs analysés)
- **Taux de victoire à domicile :**
  - Pré-COVID (2015-2019) : **45,6 %**
  - Huis clos (2020-2021) : **40,3 %** (baisse significative de 5,5 points)
  - Post-COVID (2021-2025) : **46,4 %** (retour progressif au niveau initial)
- **Tests Statistiques :**
  - Test du Chi-deux : $\chi^2 = 22.83$, $p = 1.1 \times 10^{-5}$ (différence hautement significative selon la période).
  - ANOVA sur la différence de buts : $F(2, 18008) = 11.26$, $p < 10^{-5}$.
  - Régression logistique (Odds Ratios) : L'avantage en tirs cadrés (`sot_diff`) est le prédicteur le plus fort ($\text{OR} = 1.39$, $p < 2 \times 10^{-16}$). Le huis clos réduit significativement les odds de victoire à domicile ($\text{OR} = 0.86$, $p = 0.005$).

### Structure du Projet
```text
Home-Advantage-Study/
├── .gitignore                      # Fichiers et dossiers ignorés par Git
├── Home-Advantage-Study.Rproj      # Fichier projet RStudio / VS Code
├── README.md                       # Documentation du projet
├── poster.tex                      # Code source LaTeX du poster A0 (3 colonnes)
├── poster.pdf                      # Poster scientifique A0 généré
├── R/                              # Scripts R
│   ├── 01_download_clean.R         # Téléchargement et nettoyage des données
│   ├── 02_eda_plots.R              # Analyse exploratoire et 4 graphiques ggplot2
│   ├── 03_statistical_inference.R  # Modélisation et inférence statistique (Chi2, ANOVA, Logit)
│   └── run_all.R                   # Script maître exécutant toute la chaîne
├── data/                           # Données du projet
│   ├── raw/                        # Fichiers CSV bruts (football-data.co.uk)
│   └── clean/                      # Données propres (.rds et .csv, 18 009 lignes)
└── figures/                        # Graphiques PDF et PNG haute résolution (01 à 04)
```

### Instructions d'Exécution
Pour exécuter l'ensemble du pipeline en une seule commande depuis R ou votre terminal :
```r
export R_LIBS_USER="$HOME/.local/lib/R/library"
Rscript -e ".libPaths('$HOME/.local/lib/R/library'); source('R/run_all.R', encoding='UTF-8')"
```

### Utilisation de l'IA (Disclosure)
- **Niveau d'utilisation :** Partielle -- 40 %
- **Outils :** Claude Code (Anthropic Opus 5.5). L'IA a assisté la structuration du projet, l'automatisation du téléchargement des données, le nettoyage `tidyverse`, la génération des graphiques `ggplot2` et l'écriture des modèles statistiques.

---

## English

### Project Overview
This project investigates the evolution of home advantage across Europe's top 5 football leagues (**Premier League**, **Ligue 1**, **Bundesliga**, **Serie A**, **La Liga**) over 10 seasons (2015-2016 to 2024-2025). The goal is to measure the impact of closed-door matches during the COVID-19 pandemic and evaluate crowd influence.

### Author & Repository
- **Author:** Oussama Missaoui
- **Program:** 1st Year Engineering Student in Statistics & Information Analysis (ESSAI)
- **GitHub Repository:** [oussamamissaoui-alt/Home-Advantage-Study](https://github.com/oussamamissaoui-alt/Home-Advantage-Study)

### Key Findings (18,009 matches analyzed)
- **Home win rate:** Pre-COVID: **45.6%** | Lockdown (Huis clos): **40.3%** | Post-COVID: **46.4%**
- **Statistical Tests:** Chi-squared ($\chi^2 = 22.83, p = 1.1 \times 10^{-5}$), ANOVA ($F = 11.26, p < 10^{-5}$).
- **Logistic Regression:** Shots on target difference (`sot_diff`) is the strongest predictor ($\text{OR} = 1.39, p < 10^{-16}$). Lockdown significantly reduced home win odds ($\text{OR} = 0.86, p = 0.005$).

### How to Run
```bash
export R_LIBS_USER="$HOME/.local/lib/R/library"
Rscript -e ".libPaths('$HOME/.local/lib/R/library'); source('R/run_all.R', encoding='UTF-8')"
```

### AI Disclosure
- **Level:** Partial -- 40% (assisted by Claude Code Opus 5.5 for project scaffolding, data pipeline, ggplot2 visualizations, and statistical modeling).
