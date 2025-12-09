hands = ["グー", "チョキ", "パー"]

loop do
   puts "じゃんけん…"

player = nil

loop do
  puts "0（グー）1（チョキ）2（パー）3（戦わない）"
  player = gets.to_i

  if player >= 0 && player <= 3
    break
  else puts "0~3の数字を入力してください"
  end
end

  if player == 3
  puts "戦いませんでした"
  break
end

computer = rand(0..2)

puts "あなた：#{hands[player]}"
puts "相手：#{hands[computer]}"

if player == computer
  puts "あいこ！もう一回"
  next

elsif (player == 0 && computer == 1) ||
      (player == 1 && computer == 2) ||
      (player == 2 && computer == 0)
  puts "じゃんけん勝ち！あっち向いてホイ"

  finger = nil
  loop do
    puts "0(上) 1(下) 2(左) 3(右)"
    finger = gets.to_i

    if finger >= 0 && finger <= 3
      break
    else
      puts "0~3の数字を入力してください"
    end
  end 

  directions = ["上", "下", "左", "右"]
  enemy = rand(0..3)

  puts "あなた：#{directions[finger]}"
  puts "相手：#{directions[enemy]}"

  if finger == enemy
    puts "あなたの勝ち！"
    break
  else 
    puts "勝負つかず…もう一回じゃんけん！"
    next
  end

else
  puts "じゃんけん負け！あっち向いてホイ"

  face = nil
  loop do
    puts "0(上) 1(下) 2(左) 3(右)"
    face = gets.to_i

    if face >= 0 && face <= 3
      break
    else
      puts "0~3の数字を入力してください"
    end
  end    

  directions = ["上", "下", "左", "右"]
  enemy = rand(0..3)

  puts "あなた：#{directions[face]}"
  puts "相手：#{directions[enemy]}"

  if face == enemy
    puts "あなたの負け…"
    break
  else
    puts "勝負つかず…もう一回じゃんけん！"
    next
  end
 end
end