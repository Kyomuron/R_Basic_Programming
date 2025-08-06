#----準備----
# パッケージの読み込み
pacman::p_load(tidyverse, psych, gt, sjPlot)

#----データの読み込みと確認----
data(iris)

#----新しい列を追加----

# オリジナルのデータ
head(iris)

# 長さをミリメートル単位に変換した変数を作成
# 新しい列を右側に追加する際にはdplyrパッケージのmutate()関数
# mutate(新しい変数名 = 変数の計算式など)
iris_mm <- iris |> 
  mutate(Sepal_Length_mm = Sepal.Length * 1000,
         Petal_Length_mm = Petal.Length * 1000)

# 変換後のデータの確認
head(iris_mm)

# 変数を対数変換
iris_log <- iris |> 
  mutate(Sepal_Width_log = log(Sepal.Width),
         Petal_Width_log = log(Petal.Width))

#----数値を集計する----

# 平均値と標準偏差を集計
mean(iris$Sepal.Length)
mean(iris$Petal.Length)

sd(iris$Sepal.Length)
sd(iris$Petal.Length)

# summarise(集計後の列名 = 変数の計算など)
iris |> 
  summarise(
    Sepal_Length_mean = mean(Sepal.Length),
    Sepal_Length_sd = sd(Sepal.Length),
    Petal_Length_mean = mean(Petal.Length),
    Petal_Length_sd = sd(Petal.Length))

# 特定の変数でグループ化
iris |> 
  group_by(Species) |> 
  summarise(
    Sepal_Length_mean = mean(Sepal.Length),
    Sepal_Length_sd = sd(Sepal.Length),
    Sepal_Length_min = min(Sepal.Length),
    Sepal_Length_max = max(Sepal.Length),
    Petal_Length_mean = mean(Petal.Length),
    Petal_Length_sd = sd(Petal.Length),
    Petal_Length_min = min(Petal.Length),
    Petal_Length_max = max(Petal.Length))

# 記述統計をViewerで表示させる
iris |> 
  group_by(Species) |> 
  summarise(
    Sepal_Length_mean = mean(Sepal.Length),
    Sepal_Length_sd = sd(Sepal.Length),
    Sepal_Length_min = min(Sepal.Length),
    Sepal_Length_max = max(Sepal.Length),
    Petal_Length_mean = mean(Petal.Length),
    Petal_Length_sd = sd(Petal.Length),
    Petal_Length_min = min(Petal.Length),
    Petal_Length_max = max(Petal.Length)) |> 
  gt()

#----可視化----
# ggplot2で可視化

# ggplot(データ) +
#  aes(x軸の変数, y軸の変数) +
#  各グラフのコマンド

# 箱ひげ図：geom_boxplot()
iris |> 
  ggplot() +
  aes(x = Species,
      y = Sepal.Length) +
  geom_boxplot()

# 見た目の修正
# エラーバーをつけ、軸のラベルを修正
# y軸の上限・下限を設定
iris |> 
  ggplot() +
  aes(x = Species,
      y = Sepal.Length,
      fill = Species) +
  stat_boxplot(geom = "errorbar", width = 0.3) +
  geom_boxplot() +
  theme_bw() +
  labs(x = "Species",
       y = "Sepal Length") +
  scale_y_continuous(limits = c(0, 10))

# geom_jitterで点を追加
iris |> 
  ggplot() +
  aes(x = Species,
      y = Sepal.Length,
      fill = Species) +
  stat_boxplot(geom = "errorbar", width = 0.3) +
  geom_boxplot() +
  geom_jitter(color = "black", size = 1.5, width = 0.2) +
  theme_bw() +
  labs(x = "Species",
       y = "Sepal Length") +
  scale_y_continuous(limits = c(0, 10))
