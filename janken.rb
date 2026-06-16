HANDS = {
  "0" => "グー",
  "1" => "チョキ",
  "2" => "パー"
}.freeze

def player_hand
  loop do
    puts "じゃんけん..."
    puts "0(グー) 1(チョキ) 2(パー)"
    print "> "

    input = gets&.chomp
    return input if HANDS.key?(input)

    puts "0、1、2のいずれかを入力してください"
  end
end

def result(player, computer)
  return "draw" if player == computer

  win_patterns = [
    ["0", "1"],
    ["1", "2"],
    ["2", "0"]
  ]

  win_patterns.include?([player, computer]) ? "win" : "lose"
end

loop do
  player = player_hand
  computer = HANDS.keys.sample

  puts "ホイ！"
  puts "あなた: #{HANDS[player]}"
  puts "相手: #{HANDS[computer]}"

  case result(player, computer)
  when "win"
    puts "あなたの勝ちです"
    break
  when "lose"
    puts "あなたの負けです"
    break
  else
    puts "あいこで..."
  end
end
