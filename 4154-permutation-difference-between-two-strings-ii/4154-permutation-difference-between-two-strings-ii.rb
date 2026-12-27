=begin
Brute Force

def find_permutation_difference(s, t)
  n = s.size
  used = Array.new(n, false)
  total = 0
  n.times do |i|
    n.times do |j|
      next if used[j] || t[j] != s[i]
      used[j] = true
      total += (i - j).abs
      break
    end
  end
  total
end
=end

def find_permutation_difference(s, t)
  a = s.bytes
  b = t.bytes
  pos = Array.new(123) { [] }
  b.each_with_index { |c, j| pos[c] << j }
  ptr = Array.new(123, 0)
  total = 0
  i = 0
  n = a.size
  while i < n
    c = a[i]
    total += (i - pos[c][ptr[c]]).abs
    ptr[c] += 1
    i += 1
  end
  total
end
