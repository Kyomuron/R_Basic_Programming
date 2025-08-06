#----準備----
# パッケージの読み込み: library()関数を使う場合
library(tidyverse)
library(psych)
library(gt)
library(sjPlot)

# パッケージの読み込み: pacmanパッケージを使う場合
# install.packages("pacman") # 初回のみ実行
pacman::p_load(tidyverse, psych, gt, sjPlot)

# データの読み込み
data(iris)

# データの確認
head(iris)
str(iris)

#----データをCSVとして保存----
# ワーキングディレクトリの設定
# setwd("保存したいパス")
# Shift + Ctrl + H

write_csv(iris, "iris.csv")

#----パイプ演算子----
# 旧バージョンではmagrittrパッケージに含まれる %>%
# R 4.1.0以降では |> が使える

iris |> 
  select(Species, Sepal.Length, Sepal.Width) |> 
  group_by(Species) |> 
  summarise(
    mean_length = mean(Sepal.Length),
    mean_width = mean(Sepal.Width)) |> 
  arrange(desc(mean_length)) |> 
  gt() |> 
  tab_header(
    title = "Iris Species Summary",
    subtitle = "Mean Sepal Length and Width by Species") |> 
  cols_label(
    Species = "Species",
    mean_length = "Mean Sepal Length",
    mean_width = "Mean Sepal Width")

# パイプ演算子を使わないと...
iris_selected <- select(iris, Species, Sepal.Length, Sepal.Width)
iris_grouped <- group_by(iris_selected, Species)
iris_summarised <- summarise(iris_grouped,
                             mean_length = mean(Sepal.Length),
                             mean_width = mean(Sepal.Width))
iris_arranged <- arrange(iris_summarised, desc(mean_length))
iris_table <- gt(iris_arranged)
iris_with_header <- tab_header(iris_table,
                               title = "Iris Species Summary",
                               subtitle = "Mean Sepal Length and Width by Species")
final_table <- cols_label(iris_with_header,
                          Species = "Species",
                          mean_length = "Mean Sepal Length",
                          mean_width = "Mean Sepal Width")

# パイプ演算子の練習

iris |> 
  head()

iris |>
  tail()

iris |>
  str()

# 特定の列を表示
iris$Species

unique(iris$Species)

iris$Species |> 
  unique()
