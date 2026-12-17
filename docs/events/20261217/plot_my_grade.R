#!/bin/env Rscript
library(ggplot2)

grades_history <- read.csv("my_grade.csv")
grades_history <- grades_history[!is.na(grades_history$grade), ]
grades_history$commit_moment <- as.POSIXct(
  paste(grades_history$commit_date, grades_history$commit_time),
  tz = "Europe/Stockholm"
)

ggplot(grades_history, aes(x = commit_moment, y = grade)) +
  geom_step() +
  geom_point() +
  scale_y_continuous(limits = c(1, 10), breaks = 1:10) +
  labs(
    title = "Richel's grade per commit",
    x = "Commit date and time",
    y = "Grade"
  )

ggsave("my_grade.svg", width = 7, height = 4)
