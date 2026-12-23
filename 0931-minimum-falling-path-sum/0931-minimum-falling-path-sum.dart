/*
Brute Force

class Solution {
  int minFallingPathSum(List<List<int>> matrix) {
    int n = matrix.length;
    const int inf = 1 << 60;
    int fall(int i, int j) {
      if (j < 0 || j >= n) return inf;
      if (i == n - 1) return matrix[i][j];
      int best = fall(i + 1, j);
      int l = fall(i + 1, j - 1), r = fall(i + 1, j + 1);
      if (l < best) best = l;
      if (r < best) best = r;
      return matrix[i][j] + best;
    }
    int ans = inf;
    for (int j = 0; j < n; j++) {
      int v = fall(0, j);
      if (v < ans) ans = v;
    }
    return ans;
  }
}
*/

/*
Better Approach

class Solution {
  int minFallingPathSum(List<List<int>> matrix) {
    int n = matrix.length;
    const int inf = 1 << 60;
    List<List<int?>> memo = List.generate(n, (_) => List<int?>.filled(n, null));
    int fall(int i, int j) {
      if (j < 0 || j >= n) return inf;
      if (i == n - 1) return matrix[i][j];
      int? cached = memo[i][j];
      if (cached != null) return cached;
      int best = fall(i + 1, j);
      int l = fall(i + 1, j - 1), r = fall(i + 1, j + 1);
      if (l < best) best = l;
      if (r < best) best = r;
      int res = matrix[i][j] + best;
      memo[i][j] = res;
      return res;
    }
    int ans = inf;
    for (int j = 0; j < n; j++) {
      int v = fall(0, j);
      if (v < ans) ans = v;
    }
    return ans;
  }
}
*/

class Solution {
  int minFallingPathSum(List<List<int>> matrix) {
    int n = matrix.length;
    List<int> dp = List.of(matrix[0]);
    for (int i = 1; i < n; i++) {
      List<int> cur = List.filled(n, 0);
      for (int j = 0; j < n; j++) {
        int best = dp[j];
        if (j > 0 && dp[j - 1] < best) best = dp[j - 1];
        if (j < n - 1 && dp[j + 1] < best) best = dp[j + 1];
        cur[j] = matrix[i][j] + best;
      }
      dp = cur;
    }
    return dp.reduce((a, b) => a < b ? a : b);
  }
}
