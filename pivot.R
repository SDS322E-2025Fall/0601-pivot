library(tidyverse)

# pivot longer
df <- tibble(
  id = c("A", "B", "C"),
  bp1 = c(100, 140, 120),
  bp2 = c(120, 115, 125)
)

df |> pivot_longer(cols = ..., names_to = ..., values_to = ...)

######################################################################
######################################################################
# Your time

df <- billboard |>
  select(artist, track,  wk1, wk2) |>
  head(5)

df |>
  pivot_longer(cols = ..., names_to = ..., values_to = ...)

######################################################################
######################################################################
# What would you do if you want to pivot all the week columns (`wk1`, `wk2`, ..., `wk76`) longer?
billboard |>
  head(5) |>
  pivot_longer(cols = ..., names_to = "week", values_to = "rank")

######################################################################
######################################################################
df <- tibble(
  id = c("A", "B", "B", "A", "A"),
  measurement = c("bp1", "bp1", "bp2", "bp2", "bp3"),
  value = c(100, 140, 115, 120, 105)
)

df |> pivot_wider(names_from = ..., values_from = ...)

######################################################################
######################################################################
# Your time
# Practice `pivot_wider()` to get back the original `df`
df <- billboard |>
  select(artist, track,  wk1, wk2) |>
  head(5) |>
  pivot_longer(cols = c(wk1, wk2), names_to = "week", values_to = "rank")

df |>
  pivot_wider(names_from = ..., values_from = ...)

######################################################################
######################################################################
# the anscombe example
dt <- rownames_to_column(anscombe, var = "id") |>
  as_tibble()

dt2 <- dt |>
  pivot_...(...) |>
  ...(variable, into = c("type", "set"), sep = 1) |>
  pviot_...(...)

dt2 |>
  ggplot(aes(x = x, y = y)) +
  geom_point() +
  geom_smooth(method = "lm") +
  facet_wrap(vars(set), ncol = 2)
