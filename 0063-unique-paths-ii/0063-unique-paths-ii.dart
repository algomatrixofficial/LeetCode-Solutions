/*
Brute Force

class Solution {
  int uniquePathsWithObstacles(List<List<int>> obstacleGrid) {
    int m = obstacleGrid.length, n = obstacleGrid[0].length;
    int paths(int i, int j) {
      if (i >= m || j >= n || obstacleGrid[i][j] == 1) return 0;
      if (i == m - 1 && j == n - 1) return 1;
      return paths(i + 1, j) + paths(i, j + 1);
    }
    return paths(0, 0);
  }
}
*/

/*
Better Approach

class Solution {
  int uniquePathsWithObstacles(List<List<int>> obstacleGrid) {
    int m = obstacleGrid.length, n = obstacleGrid[0].length;
    List<List<int>> memo = List.generate(m, (_) => List.filled(n, -1));
    int paths(int i, int j) {
      if (i >= m || j >= n || obstacleGrid[i][j] == 1) return 0;
      if (i == m - 1 && j == n - 1) return 1;
      if (memo[i][j] == -1) memo[i][j] = paths(i + 1, j) + paths(i, j + 1);
      return memo[i][j];
    }
    return paths(0, 0);
  }
}
*/

class Solution {
  int uniquePathsWithObstacles(List<List<int>> obstacleGrid) {
    int n = obstacleGrid[0].length;
    List<int> dp = List.filled(n, 0);
    dp[0] = 1;
    for (List<int> row in obstacleGrid) {
      for (int j = 0; j < n; j++) {
        if (row[j] == 1) {
          dp[j] = 0;
        } else if (j > 0) {
          dp[j] += dp[j - 1];
        }
      }
    }
    return dp[n - 1];
  }
}
