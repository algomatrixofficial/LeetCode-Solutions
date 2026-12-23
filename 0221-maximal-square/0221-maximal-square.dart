/*
Brute Force

class Solution {
  int maximalSquare(List<List<String>> matrix) {
    int m = matrix.length, n = matrix[0].length;
    bool allOnes(int i, int j, int k) {
      for (int t = 0; t <= k; t++) {
        if (matrix[i + k][j + t] != '1' || matrix[i + t][j + k] != '1') return false;
      }
      return true;
    }
    int best = 0;
    for (int i = 0; i < m; i++) {
      for (int j = 0; j < n; j++) {
        int k = 0;
        while (i + k < m && j + k < n && allOnes(i, j, k)) k++;
        if (k > best) best = k;
      }
    }
    return best * best;
  }
}
*/

/*
Better Approach

class Solution {
  int maximalSquare(List<List<String>> matrix) {
    int m = matrix.length, n = matrix[0].length;
    List<List<int>> dp = List.generate(m + 1, (_) => List.filled(n + 1, 0));
    int best = 0;
    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        if (matrix[i - 1][j - 1] == '1') {
          int a = dp[i - 1][j], b = dp[i][j - 1], c = dp[i - 1][j - 1];
          int lo = a < b ? a : b;
          if (c < lo) lo = c;
          dp[i][j] = 1 + lo;
          if (dp[i][j] > best) best = dp[i][j];
        }
      }
    }
    return best * best;
  }
}
*/

class Solution {
  int maximalSquare(List<List<String>> matrix) {
    int n = matrix[0].length;
    List<int> dp = List.filled(n + 1, 0);
    int best = 0;
    for (List<String> row in matrix) {
      int diag = 0;
      for (int j = 1; j <= n; j++) {
        int up = dp[j];
        if (row[j - 1] == '1') {
          int lo = up < dp[j - 1] ? up : dp[j - 1];
          if (diag < lo) lo = diag;
          dp[j] = 1 + lo;
        } else {
          dp[j] = 0;
        }
        if (dp[j] > best) best = dp[j];
        diag = up;
      }
    }
    return best * best;
  }
}
