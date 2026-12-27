=begin
Brute Force

def length_of_longest_substring(s)
  longest = 0
  (0...s.size).each do |left|
    seen = {}
    (left...s.size).each do |right|
      break if seen[s[right]]
      seen[s[right]] = true
      longest = [longest, right - left + 1].max
    end
  end
  longest
end
=end

=begin
Better Approach

def length_of_longest_substring(s)
  seen = {}
  left = 0
  longest = 0
  (0...s.size).each do |right|
    while seen[s[right]]
      seen.delete(s[left])
      left += 1
    end
    seen[s[right]] = true
    longest = [longest, right - left + 1].max
  end
  longest
end
=end

def length_of_longest_substring(s)
  last = Array.new(128, -1)
  left = 0
  longest = 0
  s.each_byte.with_index do |c, right|
    left = last[c] + 1 if last[c] >= left
    last[c] = right
    longest = right - left + 1 if right - left + 1 > longest
  end
  longest
end
