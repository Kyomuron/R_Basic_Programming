#----準備----
# パッケージの読み込み
pacman::p_load(tidyverse, psych, gt, sjPlot)

#----データの読み込みと確認----
data(iris)

# データの確認：最初の6行を表示させる際にはhead()関数
head(iris)

iris |> # パイプ演算子を使った場合
  head()

# データの確認：データの構造を表示させる際にはstr()関数
str(iris)

iris |> # パイプ演算子を使った場合
  str()

# 特定の列を表示
iris$Species # データの列の表示にはドルマーク

# 特定の列の値の水準を表示させる際にはunique()関数
unique(iris$Species)

iris$Species |> # パイプ演算子を使った場合
  unique()

#----データの抽出----
#----列の抽出----
# 特定の列を抽出する際にはdplyrパッケージのselect()関数
# Sepal.LengthとSpeciesの列を抽出
iris_sepal_length <- dplyr::select(iris, Sepal.Length, Species)

head(iris_sepal_length) # 中身の確認

iris_sepal_length_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::select(Sepal.Length, Species)

head(iris_sepal_length_pipe) # 中身の確認

# 列名の変更
iris_sepal_Length_2 <- dplyr::select(iris, Length = Sepal.Length, Species)

head(iris_sepal_Length_2) # 中身の確認

iris_sepal_Length_pipe_2 <- iris |> # パイプ演算子を使った場合
  dplyr::select(Length = Sepal.Length, Species)

head(iris_sepal_Length_pipe_2) # 中身の確認

# 特定の列を除外する場合はマイナス演算子
iris_sepal_length_exclude <- dplyr::select(iris, -Sepal.Length)

head(iris_sepal_length_exclude) # 中身の確認

iris_sepal_length_exclude_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::select(-Sepal.Length)

head(iris_sepal_length_exclude_pipe) # 中身の確認

#----行の抽出----
# 特定の条件に該当する行を抽出する際にはdplyrパッケージのfilter()関数
# Speciesがsetosaの行を抽出
# 「==」は等しいという意味
iris_setosa <- dplyr::filter(iris, Species == "setosa")

head(iris_setosa) # 中身の確認

iris_setosa_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::filter(Species == "setosa")

head(iris_setosa_pipe) # 中身の確認

# Speciesがsetosa以外の行を抽出
# 「!=」は等しくないという意味
iris_not_setosa <- dplyr::filter(iris, Species != "setosa")

head(iris_not_setosa) # 中身の確認

iris_not_setosa_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::filter(Species != "setosa")

head(iris_not_setosa_pipe) # 中身の確認

# 複数の条件
# SpeciesがsetosaかつSepal.Lengthが5.0より大きい行を抽出
# 「&」は論理積（AND）を意味する演算子
iris_setosa_and_length <- dplyr::filter(iris, Species == "setosa" & Sepal.Length > 5.0)

head(iris_setosa_and_length) # 中身の確認

iris_setosa_and_length_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::filter(Species == "setosa" & Sepal.Length > 5.0)

head(iris_setosa_and_length_pipe) # 中身の確認

# Speciesがsetosaまたはversicolorの行を抽出
# 「%in%」は指定した値のいずれかに該当するかどうかを確認する演算子
iris_setosa_or_versicolor <- dplyr::filter(iris, Species %in% c("setosa", "versicolor"))

head(iris_setosa_or_versicolor) # 中身の確認

iris_setosa_or_versicolor_pipe <- iris |> # パイプ演算子を使った場合
  dplyr::filter(Species %in% c("setosa", "versicolor"))

head(iris_setosa_or_versicolor_pipe) # 中身の確認

#----応用----
# Speciesがsetosaもしくはversicolorの行を抽出し
# Sepal.Length・Sepal.Width・Speciesの列を抽出し
# LengthとWidthという名前に変更
iris_setosa_versicolor_pipe <- iris |> 
  dplyr::filter(Species %in% c("setosa", "versicolor")) |>
  dplyr::select(Length = Sepal.Length, Width = Sepal.Width, Species)

head(iris_setosa_versicolor_pipe) # 中身の確認
