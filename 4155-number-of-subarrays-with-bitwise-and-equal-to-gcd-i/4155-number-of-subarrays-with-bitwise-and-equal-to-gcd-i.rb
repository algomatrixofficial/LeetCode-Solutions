=begin
Brute Force

def count_subarrays(nums)
  n = nums.size
  count = 0
  n.times do |i|
    a = g = nums[i]
    (i...n).each do |j|
      a &= nums[j]
      g = g.gcd(nums[j])
      count += 1 if a == g
    end
  end
  count
end
=end

def count_subarrays(nums)
  groups = []
  count = 0
  nums.each_with_index do |x, j|
    nxt = []
    groups.each do |a, g, lo, hi|
      a &= x
      g = g.gcd(x)
      last = nxt[-1]
      if last && last[0] == a && last[1] == g
        last[3] = hi
      else
        nxt << [a, g, lo, hi]
      end
    end
    last = nxt[-1]
    if last && last[0] == x && last[1] == x
      last[3] = j
    else
      nxt << [x, x, j, j]
    end
    groups = nxt
    groups.each { |a, g, lo, hi| count += hi - lo + 1 if a == g }
  end
  count
end
