=begin
Brute Force

def cherry_pickup(grid)
  m = grid.size
  n = grid[0].size
  best = lambda do |r, c1, c2|
    return -Float::INFINITY if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n
    here = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]
    return here if r == m - 1
    here + [-1, 0, 1].product([-1, 0, 1]).map { |d1, d2| best.call(r + 1, c1 + d1, c2 + d2) }.max
  end
  best.call(0, 0, n - 1)
end
=end

=begin
Better Approach

def cherry_pickup(grid)
  m = grid.size
  n = grid[0].size
  memo = {}
  best = lambda do |r, c1, c2|
    return -Float::INFINITY if c1 < 0 || c1 >= n || c2 < 0 || c2 >= n
    key = (r * n + c1) * n + c2
    return memo[key] if memo.key?(key)
    res = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]
    res += [-1, 0, 1].product([-1, 0, 1]).map { |d1, d2| best.call(r + 1, c1 + d1, c2 + d2) }.max if r < m - 1
    memo[key] = res
  end
  best.call(0, 0, n - 1)
end
=end

def cherry_pickup(grid)
  m = grid.size
  n = grid[0].size
  neg = -Float::INFINITY
  dp = Array.new(n) { Array.new(n, neg) }
  dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0)
  (1...m).each do |r|
    nxt = Array.new(n) { Array.new(n, neg) }
    n.times do |c1|
      n.times do |c2|
        prev = neg
        ([c1 - 1, 0].max..[c1 + 1, n - 1].min).each do |p1|
          ([c2 - 1, 0].max..[c2 + 1, n - 1].min).each do |p2|
            prev = dp[p1][p2] if dp[p1][p2] > prev
          end
        end
        next if prev == neg
        nxt[c1][c2] = prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2])
      end
    end
    dp = nxt
  end
  [dp.flatten.max, 0].max.to_i
end
