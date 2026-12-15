#en supposant qu'il y a un gagnant : nombre_de_gagnat_au_rang1 > 0
#rapport_du_rang1 : gain pour une personne ayant 5 num + chance
loto|>
  filter(nombre_de_gagnant_au_rang1>0)|>
  summarise(
    moyenne=mean(rapport_du_rang1, na.rm=TRUE),
    minimum=min(rapport_du_rang1, na.rm=TRUE),
    maximum=max(rapport_du_rang1, na.rm=TRUE)
  )

loto|>
  summarise(
    proportion=mean(nombre_de_gagnant_au_rang1>0)*100
  )

loto<-loto|>
  mutate(
    nb_grilles_estime=
      nombre_de_gagnant_au_rang9 / rapport_du_rang9
  )

rapport_du_rang9<-(1/10)*(choose(5,1)*choose(44,4)+choose(44,5))/choose(49,5)

loto<-loto|>
  mutate(
    nb_grilles_estime=
      nombre_de_gagnant_au_rang9/rapport_du_rang9
  )

loto|>
  group_by(jour_de_tirage) |>
  summarise(
    moyenne_grilles=mean(nb_grilles_estime)
  )

loto |>
  mutate(
    moyenne_numeros = rowMeans(across(starts_with("boule_")))
  ) |>
  ggplot(aes(x = moyenne_numeros)) +
  geom_histogram(
    bins = 50,
    fill = "steelblue",
    color = "white"
  ) +
  labs(
    title = "Distribution de la moyenne des cinq numéros tirés",
    x = "Moyenne des cinq numéros",
    y = "Nombre de tirages"
  ) +
  theme_minimal()