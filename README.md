# De 45,6 % à 40,3 % : l'avantage du terrain résiste-t-il au huis clos ?

**Auteur :** Oussama Missaoui — 1ère année Élèves-Ingénieurs en Statistique & Analyse de l'Information (ESSAI), Université de Carthage  
**Contact :** `oussama.missaoui@essai.ucar.tn`

---

## Pourquoi ce projet ?

Dans le football européen, jouer à domicile donne toujours un avantage mesurable. Mais cet avantage vient-il de la foule qui pousse son équipe et met la pression sur l'arbitre, ou bien de facteurs plus simples comme la fatigue du voyage et la connaissance du terrain ?

En mars 2020, la pandémie a vidé les stades du jour au lendemain. J'ai rassemblé en R les données de **18 009 matchs** sur 10 saisons (2015–2025) dans les 5 grands championnats européens (*Premier League*, *Ligue 1*, *Bundesliga*, *Serie A*, *La Liga*) pour comparer les matchs avec public, à huis clos, et après la réouverture des tribunes.

## Ce que montrent les données

* **La chute des victoires à domicile :** sans supporters, le taux de victoire locale passe de **45,6 %** à **40,3 %**, avant de remonter à **46,4 %** dès que le public revient. Les matchs nuls ne bougent pas (~25 %) : ce sont les équipes à l'extérieur qui profitent directement du vide des stades (**29,6 % -> 34,6 %**).
* **Une différence statistiquement nette :** les tests globaux confirment que ce recul n'est pas dû au hasard ($\chi^2 = 22,83$, $p = 1,1 \times 10^{-5}$).
* **Deux mécanismes concrets :** à huis clos, l'écart moyen de buts en faveur des locaux est divisé par deux ($+0,34 \to +0,17$), et l'asymétrie des cartons jaunes au détriment des visiteurs chute également de moitié ($+0,38 \to +0,19$).
* **Ce que dit le modèle Logit :** à nombre de tirs cadrés et de fautes égal, jouer à huis clos réduit les chances de victoire à domicile de **14 %** ($\text{OR} = 0,86$, $95\