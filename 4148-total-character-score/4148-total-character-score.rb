=begin
Brute Force

def calculate_score(word, chars, limits)
  score = 0
  chars.each_char.with_index do |ch, i|
    used = 0
    word.each_char do |c|
      if c == ch && used < limits[i]
        used += 1
        score += 1
      end
    end
  end
  score
end
=end

def calculate_score(word, chars, limits)
  cnt = word.each_char.tally
  chars.each_char.with_index.sum { |ch, i| [cnt.fetch(ch, 0), limits[i]].min }
end
