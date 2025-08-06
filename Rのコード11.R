# 必要なパッケージの読み込み
pacman::p_load(tidyverse, gganimate)

# 乱数のシード設定
set.seed(123)

# 正規分布から1000個の乱数を生成
normal_data <- data.frame(
  x_value = rnorm(n = 1000, mean = 100, sd = 15))

head(normal_data)
str(normal_data)

# 正規分布の乱数をヒストグラムで可視化
normal_data |>
  ggplot(aes(x = x_value)) + # x軸の設定
  geom_histogram() +
  theme_bw()

# Y軸を確率密度に変換した場合
normal_data |>
  ggplot(aes(x = x_value)) +
  geom_histogram(aes(y = after_stat(density))) +
  theme_bw()

# 正規分布の密度プロット
# after_statはggplot2がデータから計算した統計量にアクセスするための関数
normal_data |>
  ggplot(aes(x = x_value)) +
  geom_histogram(aes(y = after_stat(density))) +
  stat_function(
    fun = dnorm, # 正規分布の密度プロット
    args = list(mean = 100, sd = 15), # 平均と標準偏差を指定
    color = "red") +
  theme_bw()

# 異なる平均と標準偏差の正規分布
comparison_data_wide <- data.frame(
  分布A_1 = rnorm(1000, mean = 50, sd = 10),
  分布A_2 = rnorm(1000, mean = 50, sd = 20),
  分布A_3 = rnorm(1000, mean = 50, sd = 30),
  分布B_1 = rnorm(1000, mean = 70, sd = 10),
  分布B_2 = rnorm(1000, mean = 70, sd = 20),
  分布B_3 = rnorm(1000, mean = 70, sd = 30),
  分布C_1 = rnorm(1000, mean = 60, sd = 10),
  分布C_2 = rnorm(1000, mean = 60, sd = 20),
  分布C_3 = rnorm(1000, mean = 60, sd = 30))

head(comparison_data_wide)
str(comparison_data_wide)

# データをロング型に変換
comparison_data <- comparison_data_wide |>
  pivot_longer(cols = everything(), 
               names_to = "分布", 
               values_to = "値")

head(comparison_data)
str(comparison_data)

# 密度プロットで比較
comparison_data |> 
  ggplot(aes(x = 値, fill = 分布)) +
  geom_density(alpha = 0.5) +
  labs(title = "異なるパラメータの正規分布の比較",
       x = "値", 
       y = "密度") +
  theme_bw()

# わかりにくいので1つの分布に限定
comparison_data |> 
  filter(分布 %in% c("分布A_1", "分布A_2", "分布A_3")) |>
  ggplot(aes(x = 値, fill = 分布)) +
  geom_density(alpha = 0.5) +
  labs(title = "分布Aの異なる標準偏差の比較",
       x = "値", 
       y = "密度") +
  theme_bw()

# サイコロの目の平均値シミュレーション
# sample関数：指定した範囲からランダムにサンプリング
# 1から6の中から10個をサンプリング
sample(1:6, 10, replace = TRUE)

# 復元抽出がない場合エラー
sample(1:6, 10, replace = FALSE)
# 上限までならOK
sample(1:6, 6, replace = FALSE)

# カスタム関数：function(引数){処理内容}
# forループ：for (変数 in 1:回数) {処理内容}
simulate_dice_means_for <- function(n_rolls, n_simulations) {
  results <- numeric(n_simulations)  # 結果を格納するベクトル
  
  for (i in 1:n_simulations) {
    results[i] <- sample(1:6, n_rolls, replace = TRUE) |> 
      mean()
  }
  
  return(results)
}

# replicate関数：同じ処理を指定した回数だけ繰り返す
simulate_dice_means <- function(n_rolls, n_simulations) {
  replicate(n_simulations, {
    sample(1:6, n_rolls, replace = TRUE) |> 
      mean()
  })
}

# 異なるサンプルサイズでシミュレーション
central_limit_theorem_data_wide <- data.frame(
  n_1 = simulate_dice_means(1, 10000),
  n_10 = simulate_dice_means(10, 10000),
  n_30 = simulate_dice_means(30, 10000),
  n_100 = simulate_dice_means(100, 10000))

head(central_limit_theorem_data_wide)
str(central_limit_theorem_data_wide)

central_limit_theorem_data <- central_limit_theorem_data_wide |>
  pivot_longer(cols = everything(), 
               names_to = "サンプルサイズ", 
               values_to = "平均値")

head(central_limit_theorem_data)

# ファセットで可視化
central_limit_theorem_data |> 
  ggplot(aes(x = 平均値)) +
  geom_histogram(aes(y = after_stat(density)), 
                 alpha = 0.7) +
  facet_wrap(~サンプルサイズ, 
             scales = "free_y") +
  theme_bw()

# ファセットの順序を変更したい場合
central_limit_theorem_data |> 
  mutate(サンプルサイズ = factor(
    サンプルサイズ, # factor関数で水準の順序を変更
    levels = c("n_1", "n_10", "n_30", "n_100"))) |>
  ggplot(aes(x = 平均値)) +
  geom_histogram(aes(y = after_stat(density)), 
                 alpha = 0.7) +
  facet_wrap(~サンプルサイズ, 
             scales = "free_y") +
  labs(title = "サイコロの目の平均値の分布",
       x = "平均値", 
       y = "密度") +
  theme_bw()

# 二項分布のシミュレーション
# rep関数：指定した値を繰り返す
binom_data <- data.frame(
  試行回数 = rep(c(10, 50, 100), each = 1000),
  成功回数 = c(
    rbinom(1000, size = 10, prob = 0.5),
    rbinom(1000, size = 50, prob = 0.5),
    rbinom(1000, size = 100, prob = 0.5))) |>
  mutate(成功率 = 成功回数 / 試行回数 * 100)

head(binom_data)
str(binom_data)

# 成功率の分布を可視化
ggplot(binom_data, aes(x = 成功率)) +
  geom_histogram(aes(y = after_stat(density)), 
                 alpha = 0.7) +
  facet_wrap(~ 試行回数) +
  labs(title = "二項分布のシミュレーション（p = 0.5）",
       subtitle = "コイン投げの成功率の分布",
       x = "成功率", 
       y = "密度") +
  theme_bw()

# map_df関数：リストやベクトルの各要素に関数を適用し
# 結果をデータフレームとして結合させる

# 無名関数の場合
(\(x) {
  data.frame(
    番号 = x,
    二乗 = x^2)
}) (1:5)

# map_dfの場合
map_df(1:5, function(x) {
  data.frame(
    番号 = x,
    二乗 = x^2)
})

# 各要素に適用させるかどうかが大きな違い
# 例：ランダムな処理の場合
set.seed(123)

# ベクトル全体を処理（全要素に同じ乱数を加算）
(\(x) {
  random_value <- rnorm(1)  # 1つの乱数
  data.frame(
    番号 = x,
    乱数加算 = x + random_value)
})(1:5)

# 各要素を個別に処理（各要素に異なる乱数を加算）
set.seed(123)
map_df(1:5, function(x) {
  random_value <- rnorm(1)  # 毎回新しい乱数
  data.frame(
    番号 = x,
    乱数加算 = x + random_value)
})

# サンプルサイズを変化させながら
# 正規分布のヒストグラムをアニメーション化
animation_data <- map_df(
  c(10, 30, 50, 100, 200, 500, 1000),
  function(n) {
    data.frame(
      サンプルサイズ = n,
      値 = rnorm(n, mean = 0, sd = 1))
  })

# アニメーション作成
ggplot(animation_data, aes(x = 値)) +
  geom_histogram(aes(y = after_stat(density)), 
                 alpha = 0.7) +
  stat_function(fun = dnorm, 
                args = list(mean = 0, sd = 1), 
                color = "red") +
  labs(title = "Sample Size: {closest_state}",
       x = "Value", 
       y = "Density") +
  theme_bw() +
  transition_states(サンプルサイズ, 
                    transition_length = 2, 
                    state_length = 1)
