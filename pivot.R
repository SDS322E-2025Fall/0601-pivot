library(tidyverse)

# pivot_longer()
df <- tibble(
  id = c("A", "B", "C"),
  bp1 = c(100, 140, 120),
  bp2 = c(120, 115, 125)
)

df |> pivot_longer(cols = ..., names_to = ..., values_to = ...)

######################################################################
# Your time (1/2)
df <- billboard |>
  select(artist, track,  wk1, wk2) |>
  head(5)

# reshape the `df` data into the long form


df2 <- billboard |> head(5) 

# (bonus) What if we want to do the pivot on all the weeks? 

######################################################################
# pivot_wider()
df <- tibble(
  id = c("A", "B", "B", "A", "A"),
  measurement = c("bp1", "bp1", "bp2", "bp2", "bp3"),
  value = c(100, 140, 115, 120, 105)
)

df |> pivot_wider(names_from = ..., values_from = ...)

######################################################################
# Your time(2/2)
dt <- rownames_to_column(anscombe, var = "id") |>
  as_tibble()

# your data reshaping code


# your ggplot2 code
