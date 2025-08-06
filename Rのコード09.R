#----準備----
# パッケージの読み込み
pacman::p_load(tidyverse, psych, gt, DT, sjPlot)

# データの読み込み
# 使用データはRevelle et al. (2009)
# パーソナリティのアンケート結果の集計
data(sat.act)

# データの確認
str(sat.act)
head(sat.act)

# genderの1と2は何を表すかの確認が必要
# 関数の使い方などもヘルプを参照
help(sat.act)

# データセットの確認
datatable(sat.act)

#----欠損値を確認する関数の作成----

# 欠損値が含まれるデータでは
# 正しい記述統計は計算できない
# 平均値の確認
mean(sat.act$ACT)
mean(sat.act$SATV)
mean(sat.act$SATQ) # NAが含まれているため

# SATQ列の欠損値を確認
sum(is.na(sat.act$SATQ))

sat.act$SATQ |> 
  is.na() |> 
  sum()

# データ全体の確認
# complete.cases()関数が便利

# 使い方はhelp(complete.cases)で確認
# complete.cases(): 欠損値がない行をTRUE/FALSEで返す
complete.cases(sat.act)

# !complete.cases(): !演算子は論理値を反転させる
!complete.cases(sat.act)

# 行列の指定：データフレーム[行の条件, 列の条件]
# 今回は全ての列を選択するため空白を入れる
sat.act[!complete.cases(sat.act), ]

# magritterパッケージのパイプ演算子
# ピリオドはプレースホルダーを表す
sat.act %>%
  .[!complete.cases(.), ]

# ネイティブパイプはエラーになる
# プレースホルダーはアンダースコア
sat.act |> 
  _[!complete.cases(_), ]

# 他のデータセットにも一般化するために関数を作成
# 無名関数：(\(引数名) 処理内容)()
# 数値を2倍にする無名関数
(\(x) x * 2)(5)

# 複数行の場合
(\(x) {
  result <- x * 2
  return(result)
})(5)

# データセットをパイプで右に送るだけでOK
sat.act[!complete.cases(sat.act), ]

sat.act |> 
  (\(x) x[!complete.cases(x), ])()

sat.act |> 
  (\(x) {
    result <- x[!complete.cases(x), ]
    return(result)
  })()

# irisのデータでも確認
data(iris)

iris |> 
  (\(x) x[!complete.cases(x), ])()

#----記述統計の計算----

# 平均値の計算：欠損値を除外
# na.rm = TRUEで欠損値を除去した上で平均を計算
mean(sat.act$SATV, na.rm = TRUE)

# パイプを使っても同様に計算可能
sat.act$SATQ |> 
  mean(na.rm = TRUE)

# 欠損値を含むACT列
mean(sat.act$ACT, na.rm = TRUE)

sat.act$ACT |> 
  mean(na.rm = TRUE)

# データの再確認
str(sat.act)

# genderやeducationごとに記述統計を計算
describeBy(sat.act, sat.act$gender)
describeBy(sat.act ~ gender)

# SATVとSATQの記述統計を性別ごとに計算
describeBy(SATV + SATQ ~ gender,
           data = sat.act)

# 複数の変数で計算
describeBy(sat.act ~ gender +  education)
describeBy(sat.act, group = list(sat.act$gender + sat.act$education))

# パイプ演算子の場合はエラー
sat.act |> 
  describeBy(~ gender +  education)

# 列を指定すればOK
# ただしパイプの意味が薄い
sat.act |> 
  describeBy(group = list(sat.act$gender + sat.act$education))

# カスタム関数の作成：function(引数){処理内容}
# ...は「いくつでも引数を受け取れる」という意味
custom_function_descriptive_statistics <- function(data, ...) {
  selected_cols <- data |> dplyr::select(...) 
  psych::describeBy(data, group = selected_cols)
}

sat.act |>
  custom_function_descriptive_statistics(
    gender, education)

# gtパッケージを使って表形式で表示
# そのままではエラー
sat.act |>
  custom_function_descriptive_statistics(
    gender, education) |> 
  gt()

# カスタム関数を修正：describeByのmat引数をTRUEにする
custom_function_descriptive_statistics_matrix <- function(data, ...) {
  selected_cols <- data |> dplyr::select(...) 
  psych::describeBy(data, group = selected_cols,
                    mat = TRUE)
}

sat.act |> 
  custom_function_descriptive_statistics_matrix(
    gender, education) |> 
  gt()

# group1やgroup2がわかりにくいので修正
sat.act |> 
  custom_function_descriptive_statistics_matrix(gender, education) |> 
  # 従属変数の行を選択（vars: 3 = age, 4 = ACT, 5 = SATV, 6 = SATQ）
  filter(vars %in% c(3, 4, 5, 6)) |> 
  # group1, group2を意味のある名前に変換
  mutate(
    Gender = case_when(
      group1 == 1 ~ "Male",
      group1 == 2 ~ "Female"),
    Education = case_when(
      group2 == 0 ~ "< High School",
      group2 == 1 ~ "High School", 
      group2 == 2 ~ "Some College",
      group2 == 3 ~ "College Graduate",
      group2 == 4 ~ "Graduate School",
      group2 == 5 ~ "Advanced Degree"),
    # 変数名も追加
    Variable = case_when(
      vars == 3 ~ "Age",
      vars == 4 ~ "ACT",
      vars == 5 ~ "SAT Verbal",
      vars == 6 ~ "SAT Quantitative")) |> 
  # 不要な列を削除
  dplyr::select(-group1, -group2, -item, -vars) |> 
  # 列の順序を調整
  relocate(Variable, Gender, Education, .before = n) |> 
  dplyr::select(Variable, Gender, Education, n, mean, sd, median, min, max) |> 
  gt() |> 
  # 列名を修正
  cols_label(
    Variable = "従属変数",
    Gender = "性別",
    Education = "教育レベル",
    n = "N",
    mean = "平均",
    sd = "標準偏差",
    median = "中央値",
    min = "最小値",
    max = "最大値") |> 
  # 小数点第二位まで表示
  fmt_number(
    columns = c(mean, sd, median),
    decimals = 2)
