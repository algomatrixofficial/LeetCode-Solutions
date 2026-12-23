=begin
Brute Force

def unique_paths_with_obstacles(obstacle_grid)
  m = obstacle_grid.size
  n = obstacle_grid[0].size
  paths = lambda do |i, j|
    return 0 if i >= m || j >= n || obstacle_grid[i][j] == 1
    return 1 if i == m - 1 && j == n - 1
    paths.call(i + 1, j) + paths.call(i, j + 1)
  end
  paths.call(0, 0)
end
=end

=begin
Better Approach

def unique_paths_with_obstacles(obstacle_grid)
  m = obstacle_grid.size
  n = obstacle_grid[0].size
  memo = {}
  paths = lambda do |i, j|
    return 0 if i >= m || j >= n || obstacle_grid[i][j] == 1
    return 1 if i == m - 1 && j == n - 1
    memo[[i, j]] ||= paths.call(i + 1, j) + paths.call(i, j + 1)
  end
  paths.call(0, 0)
end
=end

def unique_paths_with_obstacles(obstacle_grid)
  n = obstacle_grid[0].size
  dp = Array.new(n, 0)
  dp[0] = 1
  obstacle_grid.each do |row|
    n.times do |j|
      if row[j] == 1
        dp[j] = 0
      elsif j > 0
        dp[j] += dp[j - 1]
      end
    end
  end
  dp[n - 1]
end
