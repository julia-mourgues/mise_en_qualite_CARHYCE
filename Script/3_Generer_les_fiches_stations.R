# Ce script permet de générer l'ensemble des fiches de mise en qualité.
# Ces fiches sont automatiquement rangées par département. 
# Les noms de fichiers contiennent le code station et le nom de la station.


# 1. Chargement des packages
library(tidyverse)
library(carhyceCQFD)

# 2. Chargement des données

#codes des stations étudiées
stations_etude<-readRDS(here::here("Data/clean_data", 
                                   "codes_stations_suivies.rds"))

# données CARHYCE
base::load(here::here("Data/clean_data", "CARHYCE_data.rda"))

# 3. Générer les fiches

#Fonction permettant de générer toutes les fiches
generer_toutes_fiches_stations(
  stations_etude = stations_etude, #codes stations étudiées
  table_stations_etude = Table_stations_etude,
  table_ope_transect_point = Table_ope_transect_point,
  table_transect_facies_berge = Table_transect_facies_berge,
  table_granulo = Table_granulo,
  region_etude = "Normandie",
  structure_etude = "DR Normandie - Service Régional Connaissance",
  auteurs_etude = "Julia MOURGUES, Léa Bouchet, Benoit RICHARD",
  dossier_sortie = "R:/Public/04_SRC/CARHYCE/CDD/Mise_en_qualite/Fiches_stations/Fiches_stations_2026")
