library(dplyr)
library(tidyr)

control <- read.delim("data/chattool_ctrl.tsv")
experimental <- read.delim("data/chattool_iv.tsv")


control$Condition <- "control"
experimental$Condition <- "experimental"

df <- rbind(control, experimental)

df$Condition <- factor(df$Condition, levels = c("control", "experimental"))

means <- aggregate(cbind(Q1, Q2, Q3, Q4, Q5_RC, Q6, Q7_RC, Q8_RC, Q9_RC, Q10, Q11_RC) ~ Condition,
          data = df,
          FUN = mean,
          na.rm = TRUE)

delta <- means %>%
    summarise(across(matches("^Q"), ~ .[Condition == "experimental"] - .[Condition == "control"]))

means

delta

questions <- names(df) |> grep("^Q", x = _, value = TRUE)

results <- lapply(questions, function(q) {
    w_test <- wilcox.test(df[[q]] ~ df$Condition)
    t_test <- t.test(df[[q]] ~ df$Condition)
  
  data.frame(
    Question = q,
    p_value_wilcox = w_test$p.value,
    p_value_t  = t_test$p.value
  )
})

results_df <- do.call(rbind, results)
results_df

counts_df <- df %>%
  pivot_longer(
    cols = matches("^Q"),
    names_to = "question",
    values_to = "score"
  ) %>%
  count(question, score, Condition) %>%
  pivot_wider(
    names_from = Condition,
    values_from = n,
    values_fill = 0
  )

write.csv(counts_df, stdout(), row.names = FALSE)
