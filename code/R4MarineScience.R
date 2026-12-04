#------------------------------------# 
# MB5370: Techniques in Marine Science 1 
# R4Marine Science
# < Ernie Tham > 
# < 15/09/2026 >

#------------------------------------# 
# We begin by clearing the workspace and environment.
  #Checking for objects in the environment
  objects()
  #Purge global environment
  rm(list = ls())
  #Confirm that global session memory is reset
  objects()

# Importing datasets into RStudio.
  #1) Install the here() package in the console window.
  #2) Load the packages we need to read the different data file formats.
  
  library(tidyverse)
  library(readxl)
  
  
  #  Practicing importing a comma-separated value (CSV) [1], tab separated value (TSV) [2], and Excel [3] file into RStudio.
  # [1] Importing a CSV file into RStudio.
  benthic_cover <- read_csv(here::here("data/workshop1/reef_cover_log.csv"))
  # [2] Importing a TSV file into RStudio.
  acoustic_stream <- read_tsv(here::here("data/workshop1/acoustic_telemetry_stream.txt"))
  # [3] Importing an Excel file into RStudio.
  fisheries_annual <- read_excel(here::here("data/workshop1/fish_catch_data.xlsx"), sheet = "Commercial_2026")

  # Loading a dataset for mangrove data.
  mangrove_data <- read_csv(file = here::here("data/workshop1/mangrove_survey_raw.csv"))
  # Unable to load dataset as read_csv() assumes the first line contains the column names. Whereas the data is messy and contains written notes for the first couple of lines.
  
# We need to manipulate the importing of the dataset. This way we can avoid the field notes at the top and deal with N.A. values.
  mangrove_data <- read_csv(
    here::here("data/workshop1/mangrove_survey_raw.csv"),
    skip = 5,   # Skip the first 5 lines of field notes
    na = c(".", "NA", "9999", "ND", "blank"))  # Converts anomalies in the dataset to true NA.
  
# Investigating data frame architectures: Modern Tidyverse Tibbles versus legacy R tables
  

  