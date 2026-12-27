=begin
Brute Force

def max_level(x, fast_rate, slow_rate, t)
  level = x
  while level < 100
    cost = level < 70 ? fast_rate : slow_rate
    break if t < cost
    t -= cost
    level += 1
  end
  level
end
=end

def max_level(x, fast_rate, slow_rate, t)
  level = x
  if level < 70
    k = [70 - level, t / fast_rate].min
    level += k
    t -= k * fast_rate
  end
  level += [100 - level, t / slow_rate].min if level >= 70
  level
end
