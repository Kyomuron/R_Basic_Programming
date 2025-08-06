#----準備----
# パッケージの読み込み
pacman::p_load(tidyverse, psych, gt, sjPlot)

# サンプルデータの作成
Students <- data.frame(
  Student_ID = c(1, 2, 3, 4),
  Name = c("田中", "佐藤", "鈴木", "高橋"),
  Age = c(20, 21, 19, 22))

str(Students)
head(Students)

# 学生の成績情報
Scores <- data.frame(
  Student_ID = c(1, 2, 5, 6),
  Subject = c("数学", "英語", "国語", "理科"),
  Score = c(85, 92, 78, 88))

str(Scores)
head(Scores)

# 追加の学生情報
Additional_Students <- data.frame(
  Student_ID = c(7, 8),
  Name = c("山田", "渡辺"),
  Age = c(20, 21))

str(Additional_Students)
head(Additional_Students)

# 学生の住所情報
Addresses <- data.frame(
  Prefecture = c("東京", "大阪", "愛知", "福岡"),
  Population = c(1400, 880, 750, 510))

str(Addresses)
head(Addresses)

#----データフレームを縦に結合: bind_rows()関数----
# 同じ列構造のデータフレームを縦に結合
Combined_Students <- bind_rows(Students, Additional_Students)
str(Combined_Students)
head(Combined_Students)

#----データフレームを横に結合: bind_cols()関数----
# 行数が同じデータフレームを横に結合
Students_with_Addresses <- bind_cols(Students, Addresses)
str(Students_with_Addresses)
head(Students_with_Addresses)

#----内部結合: inner_join()関数----
# 両方の表に存在するデータのみ結合
Inner_Result <- inner_join(Students, Scores, by = "Student_ID")
str(Inner_Result)
head(Inner_Result)

#----左結合: left_join()関数----
# 左側（Students）のデータを全て保持
# ScoresにないものはNA
Left_Result <- left_join(Students, Scores, by = "Student_ID")
str(Left_Result)
head(Left_Result)

#----右結合: right_join()関数----
# 右側（Scores）のデータを全て保持
# StudentsにないものはNA
Right_Result <- right_join(Students, Scores, by = "Student_ID")
str(Right_Result)
head(Right_Result)

#----完全結合: full_join()関数----
# 両方の表の全データを保持
# 一致しない部分はNA
Full_Result <- full_join(Students, Scores, by = "Student_ID")
str(Full_Result)
head(Full_Result)

#----反結合: anti_join()関数----
# 左側にあって右側にないデータのみ抽出
# StudentsにあってScoresにないStudent_ID（3, 4）のみ
Anti_Result <- anti_join(Students, Scores, by = "Student_ID")
str(Anti_Result)
head(Anti_Result)

#----複数列での結合例----
# 複数の列を持つサンプルデータ
Classes <- data.frame(
  Year = c(2023, 2023, 2024, 2024),
  Semester = c(1, 2, 1, 2),
  Subject = c("数学", "英語", "数学", "英語"))

str(Classes)
head(Classes)

Class_Scores <- data.frame(
  Year = c(2023, 2023, 2024),
  Semester = c(1, 2, 1),
  Subject = c("数学", "英語", "数学"),
  Average_Score = c(75, 82, 78))

str(Class_Scores)
head(Class_Scores)


# 複数の列で結合: 引数byに複数の列を指定
multi_join_result <- left_join(Classes, Class_Scores, 
                               by = c("Year", "Semester", "Subject"))
str(multi_join_result)
head(multi_join_result)


# まとめ
# bind_rows()  : 縦方向に結合（同じ列構造が必要）
# bind_cols()  : 横方向に結合（同じ行数が必要）
# inner_join() : 両方にあるデータのみ
# left_join()  : 左側の全データ + 右側の一致データ
# right_join() : 右側の全データ + 左側の一致データ
# full_join()  : 両側の全データ
# anti_join()  : 左側にあって右側にないデータ