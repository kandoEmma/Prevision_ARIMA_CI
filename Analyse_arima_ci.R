# =============================================================
# Prévision de séries temporelles économiques - Côte d'Ivoire
# Modèles ARIMA : PIB (taux de croissance) et Chômage
# Données : Banque Mondiale via package WDI
# Auteur : KANDO Tchêtoho Gnantin Grâce Andrée-Emmanuela
# =============================================================

# --- 1. Installation et chargement des packages -------------

install.packages(c("WDI", "forecast", "ggplot2", "dplyr", "tseries"))

library(WDI)
library(forecast)
library(ggplot2)
library(dplyr)
library(tseries)

# --- 2. Importation des données -----------------------------

# PIB : taux de croissance annuel (%)
pib_data <- WDI(
  country = "CI",
  indicator = "NY.GDP.MKTP.KD.ZG",
  start = 1990,
  end = 2022
)

# Chômage : taux (% population active)
chomage_data <- WDI(
  country = "CI",
  indicator = "SL.UEM.TOTL.ZS",
  start = 1990,
  end = 2022
)

# --- 3. Nettoyage et préparation ----------------------------

pib <- pib_data %>%
  arrange(year) %>%
  select(year, NY.GDP.MKTP.KD.ZG) %>%
  rename(taux_croissance = NY.GDP.MKTP.KD.ZG) %>%
  na.omit()

chomage <- chomage_data %>%
  arrange(year) %>%
  select(year, SL.UEM.TOTL.ZS) %>%
  rename(taux_chomage = SL.UEM.TOTL.ZS) %>%
  na.omit()

# Conversion en séries temporelles
pib_ts <- ts(pib$taux_croissance,
             start = min(pib$year),
             frequency = 1)

chomage_ts <- ts(chomage$taux_chomage,
                 start = min(chomage$year),
                 frequency = 1)

# --- 4. Analyse exploratoire --------------------------------

# PIB
autoplot(pib_ts) +
  ggtitle("Taux de croissance du PIB - Côte d'Ivoire (1990-2022)") +
  xlab("Année") +
  ylab("Taux de croissance (%)") +
  theme_minimal()

# Chômage
autoplot(chomage_ts) +
  ggtitle("Taux de chômage - Côte d'Ivoire (1990-2022)") +
  xlab("Année") +
  ylab("Taux de chômage (%)") +
  theme_minimal()

# --- 5. Test de stationnarité (ADF) -------------------------

cat("=== Test ADF - PIB ===\n")
adf.test(pib_ts)

cat("=== Test ADF - Chômage ===\n")
adf.test(chomage_ts)

# Si non stationnaire : différencier
pib_diff <- diff(pib_ts)
chomage_diff <- diff(chomage_ts)

cat("=== Test ADF après différenciation - PIB ===\n")
adf.test(pib_diff)

cat("=== Test ADF après différenciation - Chômage ===\n")
adf.test(chomage_diff)

# --- 6. Identification et estimation ARIMA ------------------

# Sélection automatique du meilleur modèle ARIMA
modele_pib <- auto.arima(pib_ts, seasonal = FALSE,
                         stepwise = FALSE,
                         approximation = FALSE)

modele_chomage <- auto.arima(chomage_ts, seasonal = FALSE,
                             stepwise = FALSE,
                             approximation = FALSE)

cat("=== Modèle ARIMA - PIB ===\n")
summary(modele_pib)

cat("=== Modèle ARIMA - Chômage ===\n")
summary(modele_chomage)

# --- 7. Vérification des résidus ----------------------------

checkresiduals(modele_pib)
checkresiduals(modele_chomage)

# --- 8. Prévision sur 5 ans (2023-2027) ---------------------

prev_pib <- forecast(modele_pib, h = 14)
prev_chomage <- forecast(modele_chomage, h = 14)

# Visualisation PIB
autoplot(prev_pib) +
  ggtitle("Prévision du taux de croissance du PIB - Côte d'Ivoire") +
  xlab("Année") +
  ylab("Taux de croissance (%)") +
  theme_minimal()

# Visualisation Chômage
autoplot(prev_chomage) +
  ggtitle("Prévision du taux de chômage - Côte d'Ivoire") +
  xlab("Année") +
  ylab("Taux de chômage (%)") +
  theme_minimal()

# Affichage des valeurs prévues
cat("=== Prévisions PIB 2023-2027 ===\n")
print(prev_pib)

cat("=== Prévisions Chômage 2023-2027 ===\n")
print(prev_chomage)