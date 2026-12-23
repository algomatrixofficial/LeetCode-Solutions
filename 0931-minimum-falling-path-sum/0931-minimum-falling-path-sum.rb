=begin
Brute Force

def min_falling_path_sum(matrix)
  n = matrix.size
  fall = lambda do |i, j|
    return Float::INFINITY if j < 0 || j >= n
    return matrix[i][j] if i == n - 1
    matrix[i][j] + [fall.call(i + 1, j - 1), fall.call(i + 1, j), fall.call(i + 1, j + 1)].min
  end
  (0...n).map { |j| fall.call(0, j) }.min
end
=end

=begin
Better Approach

def min_falling_path_sum(matrix)
  n = matrix.size
  memo = {}
  fall = lambda do |i, j|
    return Float::INFINITY if j < 0 || j >= n
    return matrix[i][j] if i == n - 1
    memo[[i, j]] ||= matrix[i][j] + [fall.call(i + 1, j - 1), fall.call(i + 1, j), fall.call(i + 1, j + 1)].min
  end
  (0...n).map { |j| fall.call(0, j) }.min
end
=end

def min_falling_path_sum(matrix)
  n = matrix.size
  dp = matrix[0].dup
  (1...n).each do |i|
    dp = (0...n).map do |j|
      best = dp[j]
      best = dp[j - 1] if j > 0 && dp[j - 1] < best
      best = dp[j + 1] if j < n - 1 && dp[j + 1] < best
      matrix[i][j] + best
    end
  end
  dp.min
end
