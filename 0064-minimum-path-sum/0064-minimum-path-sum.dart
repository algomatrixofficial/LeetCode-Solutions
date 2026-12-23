/*
Brute Force

class Solution {
  int minPathSum(List<List<int>> grid) {
    int m = grid.length, n = grid[0].length;
    int best(int i, int j) {
      if (i == m - 1 && j == n - 1) return grid[i][j];
      if (i == m - 1) return grid[i][j] + best(i, j + 1);
      if (j == n - 1) return grid[i][j] + best(i + 1, j);
      int down = best(i + 1, j), right = best(i, j + 1);
      return grid[i][j] + (down < right ? down : right);
    }
    return best(0, 0);
  }
}
*/

/*
Better Approach

class Solution {
  int minPathSum(List<List<int>> grid) {
    int m = grid.length, n = grid[0].length;
    List<List<int>> memo = List.generate(m, (_) => List.filled(n, -1));
    int best(int i, int j) {
      if (i == m - 1 && j == n - 1) return grid[i][j];
      if (memo[i][j] != -1) return memo[i][j];
      int res;
      if (i == m - 1) {
        res = grid[i][j] + best(i, j + 1);
      } else if (j == n - 1) {
        res = grid[i][j] + best(i + 1, j);
      } else {
        int down = best(i + 1, j), right = best(i, j + 1);
        res = grid[i][j] + (down < right ? down : right);
      }
      memo[i][j] = res;
      return res;
    }
    return best(0, 0);
  }
}
*/

class Solution {
  int minPathSum(List<List<int>> grid) {
    int n = grid[0].length;
    const int inf = 1 << 60;
    List<int> dp = List.filled(n, inf);
    dp[0] = 0;
    for (List<int> row in grid) {
      for (int j = 0; j < n; j++) {
        int fromLeft = j > 0 ? dp[j - 1] : inf;
        dp[j] = row[j] + (dp[j] < fromLeft ? dp[j] : fromLeft);
      }
    }
    return dp[n - 1];
  }
}
