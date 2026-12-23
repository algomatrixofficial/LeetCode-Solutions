=begin
Brute Force

def maximal_square(matrix)
  m = matrix.size
  n = matrix[0].size
  all_ones = lambda do |i, j, k|
    (0..k).all? { |t| matrix[i + k][j + t] == '1' && matrix[i + t][j + k] == '1' }
  end
  best = 0
  m.times do |i|
    n.times do |j|
      k = 0
      k += 1 while i + k < m && j + k < n && all_ones.call(i, j, k)
      best = k if k > best
    end
  end
  best * best
end
=end

=begin
Better Approach

def maximal_square(matrix)
  m = matrix.size
  n = matrix[0].size
  dp = Array.new(m + 1) { Array.new(n + 1, 0) }
  best = 0
  (1..m).each do |i|
    (1..n).each do |j|
      next unless matrix[i - 1][j - 1] == '1'
      dp[i][j] = 1 + [dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]].min
      best = dp[i][j] if dp[i][j] > best
    end
  end
  best * best
end
=end

def maximal_square(matrix)
  n = matrix[0].size
  dp = Array.new(n + 1, 0)
  best = 0
  matrix.each do |row|
    diag = 0
    (1..n).each do |j|
      up = dp[j]
      dp[j] = row[j - 1] == '1' ? 1 + [up, dp[j - 1], diag].min : 0
      best = dp[j] if dp[j] > best
      diag = up
    end
  end
  best * best
end
