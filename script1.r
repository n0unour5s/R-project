
library(dplyr)

df <- read.csv("DatasetIndiv_ProjetModelisation.csv", sep = ";")
names(df)

df_abondance <- df %>%
  group_by(NumStation, Year, cespece) %>%
  summarise(Abondance = n(), .groups = "drop")

write.csv(df_abondance, "Dataset_Abondance.csv", row.names = FALSE)
