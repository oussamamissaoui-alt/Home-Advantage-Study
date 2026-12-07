# De 45,6 % ` 40,3 % : L'Avantage du Terrain Résiste-t-il au Huis Clos ?

**Analyse économétrique et statistique des 5 grands championnats européens (2015–2025)**  
**Auteur :** Oussama Missaoui — 1ère année Élèves-Ingénieurs en Statistique & Analyse de l'Information (ESSAI), Université de Carthage  
**Contact :** `oussama.missaoui@essai.ucar.tn`

---

## 1. Résumé du projet

Ce projet exploite l'exqérience naturelle des matchs joués à **huis clos** durant la pandémie de COVID-19 (mars 2020 – mai 2021) pour isoler la contribution réelle des spectateurs à l'avantage du terrain dans le football européen (*Premier League*, *Ligue 1*, *Bundesliga*, *Serie A*, *La Liga*) sur **10 saisons** ($N = 18\,009$ matchs complets, $0\,%$ de valeurs manquantes).

### Principaux résultats empiriques
* **Recul marqué sans public :** Le taux de victoire à domicile chute de **45,6 %** (Pré-COVID) à **40,3 %** (Huis clos), avant de rebondir à **46,4 %** dès la réouverture des stades (Post-COVID). Les matchs nuls restent stables (~25 %), transférant intégralement l'écart vers les victoires à l'extérieur (**29,6 % → 34,6 %**).
* **Tests d'hypothèses globaux :** Rupture statistiquement hautement significative entre régimes ($\chi^2 = 22,83, \text{ddl} = 4, p = 1,1 \times 10^{-5}$ ; ANOVA sur la diff©rence de buts : $F(2, 18006) = 11,26, p < 10^{-5}$).
* **Double mécanisme causal :** È huis clos, l'écart moyen de buts en faveur des locaux est divisé par deux ($+0,34 \to +0,17$), tout comme le surplus moyen de cartons jaunes infligés aux visiteurs ($+0,38 \to +0,19$).
* **Modèle Logit binomial :** È intensité offensive ($\Delta\text{SOT}$) et discipline ($\Delta Y, \Delta F$) égales, jouer à huis clos réduit les chances de victoire à domicile de **14 %** ($\text{OR} = 0,86$, $\text{IC} 95\,% : [0,78\;;0,94], p < 0,01$). La présence de la foule explique ainsi environ **la moitié** de l'avantage du terrain.

---

## 2. Architecture du dépôt

```text
Home-Advantage-Study/
├── R/
    ├── 01_download_clean.R         # Collecte des 50 CSV (football-data.co.uk) & nettoyage
    ├── 02_eda_visuals.R            # Génération des 4 graphiques vectoriels (ggplot2)
    ├── 03_statistical_models.R     # Tests Chi-2, ANOVA et légression Logit binomiale
    ├── 04_export_latex_macros.R    # Export dynamique des métriques vers LaTeX
    └── run_all.R                   # Script maître exécutant l'intégralité du pipeline
✜── figures/                        # Graphiques vectoriels haute définition (PDF)
✜── metrics.tex                     # Macros LaTeX générées automatiquement par R
├── poster.tex                      # Code source LaTeX du poster académique (A0 Paysage)
├── poster.pdf                      # Poster final prêt pour l'impression grand format (1 page A0)
✔── README.md                      # Documentation du projet
```

---

## 3. Reproductibilité

1. **Exécuter le pipeline statistique complet en R :**
   ```bash
   Rscript R/run_all.R
   ```

2. **Compiler le poster académique A0 Paysage :**
   ```bash
   pdflatex poster.tex && pdflatex poster.tex
   ```

---

## 4. Transparence & Références

* **Utilisation de l'IA :** Partielle — 40 % (assistance à la structuration du pipeline R et à la mise en page LaTeX).
* **Références clés :**
  * Pollard, R. (2008). *Home advantage in football: A current review of an unsolved puzzle*. Open Sports Sciences Journal, 1, 12–14.
  * Bryson, A., Dolton, P., Reade, J. J., Schreyer, D., & Singleton, C. (2021). *Causal effects of an absent crowd on performances and refereeing decisions during Covid-19*. Economics Letters, 198, 109664.
