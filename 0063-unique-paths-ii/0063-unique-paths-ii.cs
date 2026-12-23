/*
Brute Force

public class Solution {
    public int UniquePathsWithObstacles(int[][] obstacleGrid) {
        return Paths(obstacleGrid, 0, 0);
    }

    int Paths(int[][] g, int i, int j) {
        int m = g.Length, n = g[0].Length;
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        return Paths(g, i + 1, j) + Paths(g, i, j + 1);
    }
}
*/

/*
Better Approach

public class Solution {
    public int UniquePathsWithObstacles(int[][] obstacleGrid) {
        int m = obstacleGrid.Length, n = obstacleGrid[0].Length;
        int[,] memo = new int[m, n];
        for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) memo[i, j] = -1;
        return Paths(obstacleGrid, 0, 0, memo);
    }

    int Paths(int[][] g, int i, int j, int[,] memo) {
        int m = g.Length, n = g[0].Length;
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        if (memo[i, j] != -1) return memo[i, j];
        return memo[i, j] = Paths(g, i + 1, j, memo) + Paths(g, i, j + 1, memo);
    }
}
*/

public class Solution {
    public int UniquePathsWithObstacles(int[][] obstacleGrid) {
        int n = obstacleGrid[0].Length;
        long[] dp = new long[n];
        dp[0] = 1;
        foreach (int[] row in obstacleGrid) {
            for (int j = 0; j < n; j++) {
                if (row[j] == 1) dp[j] = 0;
                else if (j > 0) dp[j] += dp[j - 1];
            }
        }
        return (int)dp[n - 1];
    }
}
