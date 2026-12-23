/*
Brute Force

public class Solution {
    public int MinPathSum(int[][] grid) {
        return Best(grid, 0, 0);
    }

    int Best(int[][] g, int i, int j) {
        int m = g.Length, n = g[0].Length;
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (i == m - 1) return g[i][j] + Best(g, i, j + 1);
        if (j == n - 1) return g[i][j] + Best(g, i + 1, j);
        return g[i][j] + Math.Min(Best(g, i + 1, j), Best(g, i, j + 1));
    }
}
*/

/*
Better Approach

public class Solution {
    public int MinPathSum(int[][] grid) {
        int m = grid.Length, n = grid[0].Length;
        int[,] memo = new int[m, n];
        for (int i = 0; i < m; i++) for (int j = 0; j < n; j++) memo[i, j] = -1;
        return Best(grid, 0, 0, memo);
    }

    int Best(int[][] g, int i, int j, int[,] memo) {
        int m = g.Length, n = g[0].Length;
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (memo[i, j] != -1) return memo[i, j];
        int res;
        if (i == m - 1) res = g[i][j] + Best(g, i, j + 1, memo);
        else if (j == n - 1) res = g[i][j] + Best(g, i + 1, j, memo);
        else res = g[i][j] + Math.Min(Best(g, i + 1, j, memo), Best(g, i, j + 1, memo));
        return memo[i, j] = res;
    }
}
*/

public class Solution {
    public int MinPathSum(int[][] grid) {
        int n = grid[0].Length;
        int[] dp = new int[n];
        Array.Fill(dp, int.MaxValue);
        dp[0] = 0;
        foreach (int[] row in grid) {
            for (int j = 0; j < n; j++) {
                int fromLeft = j > 0 ? dp[j - 1] : int.MaxValue;
                dp[j] = row[j] + Math.Min(dp[j], fromLeft);
            }
        }
        return dp[n - 1];
    }
}
