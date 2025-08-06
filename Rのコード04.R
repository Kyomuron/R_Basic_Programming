# パッケージの読み込み
library(tidyverse)

# ワーキングディレクトリの設定
# Shift + Ctrl + H
# setwd(保存したデータのパス)

# データの読み込み
data <- read_csv("都道府県_データ.csv")
# data <- read_csv("都道府県_データ.csv", # Shift_JISの場合
#                  locale = locale(encoding = "Shift_JIS"))

# データの確認
str(data) # データの型
head(data) # データの最初の6行
tail(data) # データの最後の6行

# エクセルファイルを読み込む場合
library(readxl)
data_excel <- read_excel("都道府県_データ.xlsx")