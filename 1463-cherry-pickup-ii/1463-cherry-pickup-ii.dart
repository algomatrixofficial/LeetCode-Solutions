/*
Brute Force

class Solution {
  int cherryPickup(List<List<int>> grid) {
    int m = grid.length, n = grid[0].length;
    const int neg = -(1 << 40);
    int best(int r, int c1, int c2) {
      if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return neg;
      int here = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2];
      if (r == m - 1) return here;
      int next = neg;
      for (int d1 = -1; d1 <= 1; d1++) {
        for (int d2 = -1; d2 <= 1; d2++) {
          int v = best(r + 1, c1 + d1, c2 + d2);
          if (v > next) next = v;
        }
      }
      return here + next;
    }
    return best(0, 0, n - 1);
  }
}
*/

/*
Better Approach

class Solution {
  int cherryPickup(List<List<int>> grid) {
    int m = grid.length, n = grid[0].length;
    const int neg = -(1 << 40);
    Map<int, int> memo = {};
    int best(int r, int c1, int c2) {
      if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return neg;
      int key = (r * n + c1) * n + c2;
      int? cached = memo[key];
      if (cached != null) return cached;
      int res = c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2];
      if (r < m - 1) {
        int next = neg;
        for (int d1 = -1; d1 <= 1; d1++) {
          for (int d2 = -1; d2 <= 1; d2++) {
            int v = best(r + 1, c1 + d1, c2 + d2);
            if (v > next) next = v;
          }
        }
        res += next;
      }
      memo[key] = res;
      return res;
    }
    return best(0, 0, n - 1);
  }
}
*/

class Solution {
  int cherryPickup(List<List<int>> grid) {
    int m = grid.length, n = grid[0].length;
    const int neg = -(1 << 40);
    List<List<int>> dp = List.generate(n, (_) => List.filled(n, neg));
    dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
    for (int r = 1; r < m; r++) {
      List<List<int>> nxt = List.generate(n, (_) => List.filled(n, neg));
      for (int c1 = 0; c1 < n; c1++) {
        for (int c2 = 0; c2 < n; c2++) {
          int prev = neg;
          for (int p1 = c1 - 1; p1 <= c1 + 1; p1++) {
            for (int p2 = c2 - 1; p2 <= c2 + 1; p2++) {
              if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n && dp[p1][p2] > prev) prev = dp[p1][p2];
            }
          }
          if (prev == neg) continue;
          nxt[c1][c2] = prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
        }
      }
      dp = nxt;
    }
    int ans = 0;
    for (List<int> row in dp) {
      for (int v in row) {
        if (v > ans) ans = v;
      }
    }
    return ans;
  }
}
