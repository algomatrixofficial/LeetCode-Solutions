=begin
Brute Force

def jump(nums)
  n = nums.size
  go = lambda do |i|
    return 0 if i >= n - 1
    best = Float::INFINITY
    (1..nums[i]).each { |s| best = [best, 1 + go.call(i + s)].min }
    best
  end
  go.call(0)
end
=end

=begin
Better Approach

def jump(nums)
  n = nums.size
  dp = Array.new(n, Float::INFINITY)
  dp[n - 1] = 0
  (n - 2).downto(0) do |i|
    (1..[nums[i], n - 1 - i].min).each { |s| dp[i] = [dp[i], 1 + dp[i + s]].min }
  end
  dp[0]
end
=end

def jump(nums)
  jumps = 0
  stop = 0
  far = 0
  (0...nums.size - 1).each do |i|
    far = [far, i + nums[i]].max
    if i == stop
      jumps += 1
      stop = far
    end
  end
  jumps
end
