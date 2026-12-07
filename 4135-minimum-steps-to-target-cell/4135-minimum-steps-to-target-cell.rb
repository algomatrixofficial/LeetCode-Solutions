=begin
Brute Force

def min_steps_to_target(grid, target)
  m = grid.size
  n = grid[0].size
  dr = [-1, 0, 1, 0]
  dc = [0, 1, 0, -1]
  bfs = lambda do |sr, sc|
    dist = Array.new(m) { Array.new(n, -1) }
    dist[sr][sc] = 1
    q = [[sr, sc]]
    h = 0
    while h < q.size
      r, c = q[h]
      h += 1
      return dist[r][c] if r == target[0] && c == target[1]
      4.times do |d|
        next if grid[r][c][d] == 0
        nr = r + dr[d]
        nc = c + dc[d]
        next if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1
        dist[nr][nc] = dist[r][c] + 1
        q << [nr, nc]
      end
    end
    -1
  end
  best = -1
  m.times do |r|
    n.times do |c|
      g = grid[r][c]
      if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)
        d = bfs.call(r, c)
        best = d if d != -1 && (best == -1 || d < best)
      end
    end
  end
  best
end
=end

=begin
Better Approach

def min_steps_to_target(grid, target)
  m = grid.size
  n = grid[0].size
  dr = [-1, 0, 1, 0]
  dc = [0, 1, 0, -1]
  dist = Array.new(m * n, -1)
  start = target[0] * n + target[1]
  dist[start] = 0
  q = [start]
  h = 0
  while h < q.size
    cur = q[h]
    h += 1
    r, c = cur.divmod(n)
    4.times do |d|
      next if grid[r][c][d] == 0
      nr = r + dr[d]
      nc = c + dc[d]
      next if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1
      dist[nr * n + nc] = dist[cur] + 1
      q << nr * n + nc
    end
  end
  best = -1
  m.times do |r|
    n.times do |c|
      g = grid[r][c]
      d = dist[r * n + c]
      entrance = (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)
      best = d + 1 if entrance && d != -1 && (best == -1 || d + 1 < best)
    end
  end
  best
end
=end

def min_steps_to_target(grid, target)
  m = grid.size
  n = grid[0].size
  dr = [-1, 0, 1, 0]
  dc = [0, 1, 0, -1]
  dist = Array.new(m * n, -1)
  q = []
  m.times do |r|
    n.times do |c|
      g = grid[r][c]
      if (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)
        dist[r * n + c] = 1
        q << r * n + c
      end
    end
  end
  goal = target[0] * n + target[1]
  h = 0
  while h < q.size
    cur = q[h]
    h += 1
    return dist[cur] if cur == goal
    r, c = cur.divmod(n)
    g = grid[r][c]
    4.times do |d|
      next if g[d] == 0
      nr = r + dr[d]
      nc = c + dc[d]
      next if nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1
      dist[nr * n + nc] = dist[cur] + 1
      q << nr * n + nc
    end
  end
  -1
end
