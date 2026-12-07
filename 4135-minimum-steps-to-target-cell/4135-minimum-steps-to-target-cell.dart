/*
Brute Force

class Solution {
  final dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];

  int bfs(List<List<int>> grid, int sr, int sc, int tr, int tc) {
    final m = grid.length, n = grid[0].length;
    final dist = List.generate(m, (_) => List<int>.filled(n, -1));
    dist[sr][sc] = 1;
    final q = <List<int>>[[sr, sc]];
    for (var h = 0; h < q.length; h++) {
      final r = q[h][0], c = q[h][1];
      if (r == tr && c == tc) return dist[r][c];
      for (var d = 0; d < 4; d++) {
        if ((grid[r][c] >> d) & 1 == 0) continue;
        final nr = r + dr[d], nc = c + dc[d];
        if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr][nc] != -1) continue;
        dist[nr][nc] = dist[r][c] + 1;
        q.add([nr, nc]);
      }
    }
    return -1;
  }

  int minStepsToTarget(List<List<int>> grid, List<int> target) {
    final m = grid.length, n = grid[0].length;
    var best = -1;
    for (var r = 0; r < m; r++) {
      for (var c = 0; c < n; c++) {
        final g = grid[r][c];
        if ((r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)) {
          final d = bfs(grid, r, c, target[0], target[1]);
          if (d != -1 && (best == -1 || d < best)) best = d;
        }
      }
    }
    return best;
  }
}
*/

/*
Better Approach

class Solution {
  int minStepsToTarget(List<List<int>> grid, List<int> target) {
    final m = grid.length, n = grid[0].length;
    const dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];
    final dist = List<int>.filled(m * n, -1);
    final q = List<int>.filled(m * n, 0);
    var head = 0, tail = 0;
    dist[target[0] * n + target[1]] = 0;
    q[tail++] = target[0] * n + target[1];
    while (head < tail) {
      final cur = q[head++];
      final r = cur ~/ n, c = cur % n;
      for (var d = 0; d < 4; d++) {
        if ((grid[r][c] >> d) & 1 == 0) continue;
        final nr = r + dr[d], nc = c + dc[d];
        if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
        dist[nr * n + nc] = dist[cur] + 1;
        q[tail++] = nr * n + nc;
      }
    }
    var best = -1;
    for (var r = 0; r < m; r++) {
      for (var c = 0; c < n; c++) {
        final g = grid[r][c], d = dist[r * n + c];
        final entrance = (r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0);
        if (entrance && d != -1 && (best == -1 || d + 1 < best)) best = d + 1;
      }
    }
    return best;
  }
}
*/

class Solution {
  int minStepsToTarget(List<List<int>> grid, List<int> target) {
    final m = grid.length, n = grid[0].length;
    const dr = [-1, 0, 1, 0], dc = [0, 1, 0, -1];
    final dist = List<int>.filled(m * n, -1);
    final q = List<int>.filled(m * n, 0);
    var head = 0, tail = 0;
    for (var r = 0; r < m; r++) {
      for (var c = 0; c < n; c++) {
        final g = grid[r][c];
        if ((r == 0 && g & 1 != 0) || (c == n - 1 && g & 2 != 0) || (r == m - 1 && g & 4 != 0) || (c == 0 && g & 8 != 0)) {
          dist[r * n + c] = 1;
          q[tail++] = r * n + c;
        }
      }
    }
    final goal = target[0] * n + target[1];
    while (head < tail) {
      final cur = q[head++];
      if (cur == goal) return dist[cur];
      final r = cur ~/ n, c = cur % n;
      for (var d = 0; d < 4; d++) {
        if ((grid[r][c] >> d) & 1 == 0) continue;
        final nr = r + dr[d], nc = c + dc[d];
        if (nr < 0 || nr >= m || nc < 0 || nc >= n || dist[nr * n + nc] != -1) continue;
        dist[nr * n + nc] = dist[cur] + 1;
        q[tail++] = nr * n + nc;
      }
    }
    return -1;
  }
}
