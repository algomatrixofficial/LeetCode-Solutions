=begin
Brute Force

def longest_mirror_subsequence(nums)
  n = nums.size
  best = 0
  (1...(1 << n)).each do |mask|
    seq = (0...n).select { |i| mask[i] == 1 }.map { |i| nums[i] }
    half = seq.size / 2
    best = [best, seq.size].max if seq.first(half).sum == seq.last(half).sum
  end
  best
end
=end

=begin
Better Approach

def longest_mirror_subsequence(nums)
  reach = lambda do |arr|
    dp = Array.new(26) { Array.new(1001, false) }
    dp[0][500] = true
    arr.each do |x|
      25.downto(1) do |k|
        (0..1000).each do |s|
          dp[k][s + x] = true if dp[k - 1][s] && s + x >= 0 && s + x <= 1000
        end
      end
    end
    dp
  end
  n = nums.size
  best = 1
  (0..n).each do |b|
    left = reach.call(nums[0...b])
    right = reach.call(nums[b..] || [])
    (1...26).each { |k| best = [best, 2 * k].max if (0..1000).any? { |s| left[k][s] && right[k][s] } }
  end
  (0...n).each do |p|
    left = reach.call(nums[0...p])
    right = reach.call(nums[p + 1..] || [])
    (1...26).each { |k| best = [best, 2 * k + 1].max if (0..1000).any? { |s| left[k][s] && right[k][s] } }
  end
  best
end
=end

def longest_mirror_subsequence(nums)
  n = nums.size
  pre = Array.new(n + 1) { Array.new(26, 0) }
  suf = Array.new(n + 1) { Array.new(26, 0) }
  pre[0][0] = 1 << 500
  suf[n][0] = 1 << 500
  shift = ->(bits, x) { x >= 0 ? bits << x : bits >> -x }
  n.times do |i|
    26.times do |k|
      pre[i + 1][k] = pre[i][k]
      pre[i + 1][k] |= shift.call(pre[i][k - 1], nums[i]) if k > 0
    end
  end
  (n - 1).downto(0) do |i|
    26.times do |k|
      suf[i][k] = suf[i + 1][k]
      suf[i][k] |= shift.call(suf[i + 1][k - 1], nums[i]) if k > 0
    end
  end
  best = 1
  (0..n).each { |b| (1...26).each { |k| best = [best, 2 * k].max if pre[b][k] & suf[b][k] != 0 } }
  (0...n).each { |p| (1...26).each { |k| best = [best, 2 * k + 1].max if pre[p][k] & suf[p + 1][k] != 0 } }
  best
end
