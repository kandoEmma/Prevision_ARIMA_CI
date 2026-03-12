# Prévision de séries temporelles économiques — Côte d'Ivoire
**Auteur :** KANDO Tchêtoho Gnantin Grâce Andrée-Emmanuela  
**Outils :** R, packages WDI, forecast, ggplot2, tseries

## Description
Ce projet analyse et prévoit deux indicateurs macroéconomiques 
de la Côte d'Ivoire : le taux de croissance du PIB et le taux 
de chômage, sur la période 1990-2022, avec des prévisions 
jusqu'en 2036. Les données sont extraites directement depuis 
la base de données de la Banque Mondiale via le package WDI.

## Démarche

**1. Importation des données**  
Extraction automatisée via le package WDI (indicateurs 
NY.GDP.MKTP.KD.ZG et SL.UEM.TOTL.ZS).

**2. Analyse exploratoire**  
Visualisation des séries sur la période 1990-2022 et 
identification des tendances.

**3. Test de stationnarité**  
Application du test ADF (Augmented Dickey-Fuller) sur chaque 
série et différenciation si nécessaire.

**4. Modélisation ARIMA**  
Sélection automatique du meilleur modèle via `auto.arima()` 
avec optimisation des critères AIC/BIC.

**5. Prévision**  
Prévision sur 14 ans (2023-2036) avec intervalles de confiance 
à 80% et 95%.

## Résultats

### PIB — Taux de croissance annuel (%)
- Modèle retenu : ARIMA(0,1,1)
- AIC : 183.66
- Le modèle prédit une stabilisation du taux de croissance 
autour de sa moyenne récente, avec des intervalles de confiance 
qui s'élargissent progressivement, reflétant l'incertitude 
croissante à long terme.

### Chômage — Taux (% population active)
- Modèle retenu : ARIMA(0,1,1)
- AIC : 69.89
- Le modèle prédit une stabilisation du taux de chômage, 
cohérente avec la tendance observée depuis 2015. Les intervalles 
de confiance restent relativement contenus, indiquant une 
série plus prévisible que le PIB.

## Packages R utilisés
- `WDI` : extraction des données Banque Mondiale
- `forecast` : modélisation ARIMA et prévision
- `ggplot2` : visualisation
- `tseries` : tests de stationnarité
- `dplyr` : manipulation des données

## Source des données
Banque Mondiale — World Development Indicators  
https://data.worldbank.org