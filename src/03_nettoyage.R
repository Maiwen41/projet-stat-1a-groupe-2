loto <- loto_raw |>
  mutate(
    date_de_tirage = lubridate::dmy(date_de_tirage), # conversion en format date
    annee_numero_de_tirage = paste0(
      year(date_de_tirage),
      stringr::str_sub(as.character(annee_numero_de_tirage), -3)
    ),
    jour_de_tirage=stringr::str_trim(jour_de_tirage) 
  ) |>
  rename(id = annee_numero_de_tirage)

loto<- loto |>
  select(
    -contains("second_tirage"),
    -contains("codes_gagnants"),
    -date_de_forclusion,
    - numero_7, 
    - devise,
    - ...50
  )

write.csv(loto, "src/loto.csv", row.names = FALSE)



