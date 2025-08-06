#----準備----
# パッケージの読み込み
pacman::p_load(tidyverse, psych, gt, DT, sjPlot)

#----for文の基本----
# for文は「繰り返し処理」を行うための構文
# for (変数 in 範囲) { 処理 }

# 1から5まで数字を表示する
# i は「カウンター変数」（好きな名前でOK）
# 1:5 は「1から5まで」という意味
# { } の中に繰り返したい処理を書く
for (i in 1:5) {
  print(i)
}

# 10から1まで数字を表示する
for (i in 10:1) {
  print(i)
}

# ベクトルの各要素を10倍にする
numbers <- c(1, 2, 3, 4, 5)

for (num in numbers) { # カウンター変数はなんでもOK
  result <- num * 10 # resultに計算結果を保存
  print(result)
}

# 1から10までを1つずつカウントする
count <- 0 # 初期値を0に設定

for (i in 1:10) {
  count <- count + 1 # countに1を足す
  print(count) # 現在のカウントを表示
}

# 1から10までの偶数を表示する
count_even <- 0 # 偶数のカウントを初期化

for(i in 1:5) { # 1から10までの偶数を求めるために1から5までループ
  count_even <- count_even + 2 # 2ずつ足していく
  print(count_even) # 現在の偶数を表示
}

# 1から10までの奇数を表示する
count_odd <- 1 # 奇数の初期値を1に設定

for(i in 1:5) { # 1から10までの奇数を求めるために1から5までループ
  print(count_odd) # 現在の奇数を表示
  count_odd <- count_odd + 2 # 2ずつ足していく
  # print関数の位置に注意
}

count_odd <- 1 # 奇数の初期値を再度1に設定
for(i in 1:5) { # 1から10までの奇数を求めるために1から5までループ
  count_odd <- count_odd + 2 # 2ずつ足していく
  # print関数の位置に注意
  print(count_odd) # 現在の奇数を表示
}

# 1から10までの合計を求める
total <- 0 # 初期値を0に設定

for (i in 1:10) { # print関数の位置に注意
  total <- total + i
  print(total) # 途中経過を表示
}

# 最終的な合計を表示
print(total)

# 途中経過は処理が終わってからを表示させる
total <- 0 # 初期値を0に設定
for (i in 1:10) { # print関数の位置に注意
  print(total) # 途中経過を表示
  total <- total + i
}

# 最終的な合計を表示
print(total)

# 文字列にもループは適用可能
for (i in 1:5) {
  print("虚無ろん")
}

# 文字列の結合
status <- c("Vtuber準備中", "天才", "最高")

for (i in status) { # カウンター変数はなんでもOK
  print(paste("虚無ろんは", i, "です"))
}

# パイプ演算子を使うことも可能
for (i in status) {
  paste("虚無ろんは", i, "です") |> 
    print()
}

# 半角スペースが気になる場合はpaste0関数
for (i in status) {
  paste0("虚無ろんは", i, "です") |> 
    print()
}

# 区切りを指定することも可能
for (i in status) {
  paste("虚無ろんは", i, "です", sep = "_") |> 
    print()
}

#----ベクトルの要素へのアクセス----
character <- c("霊夢", "魔理沙", "早苗", "妖夢")

length(character) # ベクトルの長さを取得

# length関数でベクトルの長さを取得し
# 番号を振り分ける
for (i in 1:length(character)) { # 1からベクトルの長さまでループ
  paste0("自機", i, "：", character[i]) |>  # 各要素を表示
     print()
}

# 要素の表示方法を変えてみる
boss <- c("幽々子", "響子", "芳香", "青娥", "布都", "神子")
length(boss) # ベクトルの長さを取得

for(i in 1:length(boss)) { # 1からベクトルの長さまでループ
  paste0(i, "面ボス", "：", boss[i]) |>
    print()
}

# ベクトルの要素を逆順に表示
for(i in length(boss):1) {
  paste0(i, "面ボス", "：", boss[i]) |> 
    print()
}

#----if文の基本----

# シンプルなif文：残機システム
lives <- 3

# 不等号を使った条件分岐
if (lives > 0) { # 残機が0より多い場合
  print("まだ続行できます！")
} # 残機はまだ3あるので結果が表示される

if (lives == 0) { # 残機が0の場合
  print("ゲームオーバーです！")
} # 残機はまだ3あるので結果が表示されない

# 二択の分岐：ボムの残数チェック
bombs <- 0 # ボムがない状態

if (bombs > 0) { # もしもボムが0よりも多い場合には
  print("ボムを使用！")
} else { # それ以外の場合には
  print("ボムがありません...避けるしかない！")
}

bombs <- 2 # ボムが2つある状態
if (bombs > 0) { # もしもボムが0よりも多い場合には
  print("ボムを使用！")
} else { # それ以外の場合には
  print("ボムがありません...避けるしかない！")
}

# else ifを使った複数の条件分岐
# スコアによる腕前判定
if (score >= 100000000) { # もしもスコアが100000000以上なら
  rank <- "Lunaticシューター"
} else if (score >= 80000000) { # それ以外でスコアが80000000以上なら
  rank <- "Hardシューター"
} else if (score >= 60000000) { # それ以外でスコアが60000000以上なら
  rank <- "Normalシューター"
} else { # それ以外の場合には
  rank <- "Easyシューター"
}

# スコアを設定して結果を表示
score <- 85000000
paste0("あなたは", rank, "です！") |> 
  print()

# 論理演算子を使った条件分岐
# パワーとグレイズでのボーナス判定
power <- 4.0
graze <- 150
lives <- 1

# AND条件：両方満たす必要がある
# powerが4.0以上かつgrazeが100以上の場合
if (power >= 4.0 & graze >= 100) {
  print("スペルカードボーナス獲得！")
}

# OR条件：どちらか一つでOK
# powerが2.0未満またはlivesが1の場合
if (power < 2.0 | lives == 1) {
  print("ピンチです！慎重に行きましょう")
}

#----for文とif文の組み合わせ----
# 一定数でループを終了させる：アイテム回収
for (i in 1:10) { # 10回までループする
  
  paste0(i, "個目のアイテムを回収") |> 
    print() # アイテム回収のメッセージを表示
  
  if (i == 5) { # 5個目のアイテムで条件分岐
    print("パワーMAX！")
    
    break  # ループを抜ける
  }
}

#----実戦----
# 実戦1：スコアによる腕前判定
if (score >= 100000000) { # 条件1とその処理
  rank <- "Lunaticシューター"
} else if (score >= 80000000) { # 条件2とその処理
  rank <- "Hardシューター"
} else if (score >= 60000000) { # 条件3とその処理
  rank <- "Normalシューター"
} else { # 条件1〜3以外の場合には
  rank <- "Easyシューター"
}

# プレイヤーのスコアデータをデータフレームに格納
player_score_data <- data.frame(
  player = c("虚無ろん", "お友達A", "お友達B"),
  score = c(800000, 90000000, 70000000))

head(player_score_data) # データの最初の6行を表示
nrow(player_score_data) # データの行の数
ncol(player_score_data) # データの列の数

# データフレームの中身にアクセスする際は角カッコ
# データ[行の条件, 列の条件]
player_score_data[1, ] # 1行目のデータを表示
player_score_data[, 1] # 1列目のデータを表示

player_score_data[1, 2] # 1行目の2列目のデータを表示
player_score_data$player[] # player列の全データを表示
player_score_data$player[1] # player列の1行目のデータを表示

# プレイヤーのスコアを表示
player_score_data$score[] # score列の全データを表示
player_score_data$score[1] # score列の1行目のデータを表示

# スコアによる腕前判定をデータフレームに適用
for (i in 1:nrow(player_score_data)) { # データフレームの行数分ループ
  score <- player_score_data$score[i] # 各プレイヤーのスコアを取得
  
  if (score >= 100000000) {
    rank <- "Lunaticシューター"
  } else if (score >= 80000000) {
    rank <- "Hardシューター"
  } else if (score >= 60000000) {
    rank <- "Normalシューター"
  } else {
    rank <- "Easyシューター"
  }
  
  paste0(player_score_data$player[i], "は", rank, "です！") |> 
    print()
}

# 実戦2：西行寺幽々子との戦闘
boss_hp <- 100 # ボスのHPを100に設定
player_attacks <- c( # プレイヤーの攻撃ダメージ
  15, 20, 18, 25, 30, 22, 19, 28)

# forループ
for (attack in player_attacks) { # プレイヤーの攻撃を順に処理
  
  boss_hp <- boss_hp - attack # ボスのHPから攻撃ダメージを引く
  paste0("攻撃！ダメージ:", attack, " 残りHP:", boss_hp) |> 
    print()
  
  if (boss_hp <= 0) { # ボスのHPが0以下で条件分岐
    print("西行寺幽々子を撃破！") # 撃破メッセージを表示
    
    break # ループを終了
  }
}

# HPはマイナスにならないため条件を追加
boss_hp <- 100
player_attacks <- c(15, 20, 18, 25, 30, 22, 19, 28)

for (attack in player_attacks) {
  boss_hp <- boss_hp - attack
  
  # HPが0未満にならないように調整
  if (boss_hp < 0) {
    boss_hp <- 0
  }
  
  paste0("攻撃！ダメージ:", attack, " 残りHP:", boss_hp) |> 
    print()
  
  if (boss_hp == 0) {
    print("西行寺幽々子を撃破！")
    
    break
  }
}

# 実戦3：豊聡耳神子との戦闘
boss_hp <- 100 # 豊聡耳神子のHPを100に設定
player_damage <- 8 # プレイヤーの攻撃ダメージを8に設定

# 豊聡耳神子は7回のスペルカード使用
spell_cards <- c(
  "名誉『十二階の冠位』",
  "仙符『日出ずる処の道士』", 
  "召喚『豪族乱舞』",
  "秘宝『斑鳩寺の天球儀』",
  "光符『グセフラッシュ』",
  "神光『逆らう事なきを宗とせよ』",
  "『生まれたての神霊』")

# HPの閾値（各スペルカード発動タイミング）
# スペルカード使用の回数に合わせて設定
hp_thresholds <- c(70, 60, 50, 40, 30, 20, 10)

print("=== 豊聡耳神子戦 開始！ ===")

# 戦闘ループ
for (i in 1:20) { # 最大20回の攻撃を想定
  
  # ボスのHPは毎回プレイヤーの攻撃ダメージを引く
  boss_hp <- boss_hp - player_damage
  
  # HPが0未満にならないように調整
  if (boss_hp < 0) { # ボスのHPが0よりも小さければ
    boss_hp <- 0 # ボスのHPを0に設定
  }
  
  paste0(i, "回目の攻撃！ (残りHP: ", boss_hp, "%)") |> 
    print()
  
  if (boss_hp <= 0) { # ボスのHPが0以下になったら
    print("Clear!") # クリアメッセージを表示させて
    break # ループを終了
  }
  
  # 現在のHPが10未満になったことを示すフラグ：デフォルトはFALSE
  pattern_found <- FALSE
  
  # HPの閾値をループして、どのスペルカードを使用するか決定
  for (i in 1:length(hp_thresholds)) { # HPの閾値をループ
    
    if (boss_hp > hp_thresholds[i]) { # ボスのHPが閾値より大きい場合
      
      if (i == 1) { # 閾値の1つ目の要素(70)よりもHPが多い場合
        paste0("豊聡耳神子：通常弾幕") |> 
          print() # 通常弾幕を表示
        
      } else { # それ以外の場合はスペルカード
        spell_name <- spell_cards[i-1] # スペルカードの名前を取得
        # i=1のときは通常弾幕なので、スペルカードはi-1で取得
        
        # i=1のとき（HP > 70）：通常弾幕を表示（スペルカードは使わない）
        # i=2のとき（HP > 60）：1番目のスペルカードを使用 → spell_cards[1]が必要
        # i=3のとき（HP > 50）：2番目のスペルカードを使用 → spell_cards[2]が必要
        # i=1のときは通常弾幕のため、実際にスペルカードを使い始めるのはi=2から
        
        paste0("豊聡耳神子：", spell_name) |> 
          print()
      }
      
      # HPが10未満になったら、フラグをTRUEに変更しループを抜ける
      pattern_found <- TRUE
      break # ループを抜ける
    }
  }
  
  # spell_cards[i-1]が見つからなかった場合はフラグが立つ
  # つまり、ボスのHPが10未満になった場合かつ
  # まだHPが0よりも大きくボスが倒されていない場合
  if (!pattern_found && boss_hp > 0) {
    paste0("豊聡耳神子:", # length()は合計数を返すためラストスペカが選ばれる
           spell_cards[length(spell_cards)]) |> 
      print()
  }
}

