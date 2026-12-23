=begin
Brute Force

def min_path_sum(grid)
  m = grid.size
  n = grid[0].size
  best = lambda do |i, j|
    return grid[i][j] if i == m - 1 && j == n - 1
    return grid[i][j] + best.call(i, j + 1) if i == m - 1
    return grid[i][j] + best.call(i + 1, j) if j == n - 1
    grid[i][j] + [best.call(i + 1, j), best.call(i, j + 1)].min
  end
  best.call(0, 0)
end
=end

=begin
Better Approach

def min_path_sum(grid)
  m = grid.size
  n = grid[0].size
  memo = {}
  best = lambda do |i, j|
    return grid[i][j] if i == m - 1 && j == n - 1
    memo[[i, j]] ||=
      if i == m - 1
        grid[i][j] + best.call(i, j + 1)
      elsif j == n - 1
        grid[i][j] + best.call(i + 1, j)
      else
        grid[i][j] + [best.call(i + 1, j), best.call(i, j + 1)].min
      end
  end
  best.call(0, 0)
end
=end

def min_path_sum(grid)
  n = grid[0].size
  dp = Array.new(n, Float::INFINITY)
  dp[0] = 0
  grid.each do |row|
    n.times do |j|
      from_left = j > 0 ? dp[j - 1] : Float::INFINITY
      dp[j] = row[j] + [dp[j], from_left].min
    end
  end
  dp[n - 1]
end
