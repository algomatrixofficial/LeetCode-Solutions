/*
Brute Force

class Solution {
    public int uniquePathsWithObstacles(int[][] obstacleGrid) {
        return paths(obstacleGrid, 0, 0);
    }

    int paths(int[][] g, int i, int j) {
        int m = g.length, n = g[0].length;
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        return paths(g, i + 1, j) + paths(g, i, j + 1);
    }
}
*/

/*
Better Approach

class Solution {
    public int uniquePathsWithObstacles(int[][] obstacleGrid) {
        int m = obstacleGrid.length, n = obstacleGrid[0].length;
        Integer[][] memo = new Integer[m][n];
        return paths(obstacleGrid, 0, 0, memo);
    }

    int paths(int[][] g, int i, int j, Integer[][] memo) {
        int m = g.length, n = g[0].length;
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        if (memo[i][j] != null) return memo[i][j];
        return memo[i][j] = paths(g, i + 1, j, memo) + paths(g, i, j + 1, memo);
    }
}
*/

class Solution {
    public int uniquePathsWithObstacles(int[][] obstacleGrid) {
        int n = obstacleGrid[0].length;
        long[] dp = new long[n];
        dp[0] = 1;
        for (int[] row : obstacleGrid) {
            for (int j = 0; j < n; j++) {
                if (row[j] == 1) dp[j] = 0;
                else if (j > 0) dp[j] += dp[j - 1];
            }
        }
        return (int) dp[n - 1];
    }
}
