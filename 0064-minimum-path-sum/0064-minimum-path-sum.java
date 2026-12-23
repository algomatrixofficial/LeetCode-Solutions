/*
Brute Force

class Solution {
    public int minPathSum(int[][] grid) {
        return best(grid, 0, 0);
    }

    int best(int[][] g, int i, int j) {
        int m = g.length, n = g[0].length;
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (i == m - 1) return g[i][j] + best(g, i, j + 1);
        if (j == n - 1) return g[i][j] + best(g, i + 1, j);
        return g[i][j] + Math.min(best(g, i + 1, j), best(g, i, j + 1));
    }
}
*/

/*
Better Approach

class Solution {
    public int minPathSum(int[][] grid) {
        int[][] memo = new int[grid.length][grid[0].length];
        for (int[] row : memo) Arrays.fill(row, -1);
        return best(grid, 0, 0, memo);
    }

    int best(int[][] g, int i, int j, int[][] memo) {
        int m = g.length, n = g[0].length;
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (memo[i][j] != -1) return memo[i][j];
        int res;
        if (i == m - 1) res = g[i][j] + best(g, i, j + 1, memo);
        else if (j == n - 1) res = g[i][j] + best(g, i + 1, j, memo);
        else res = g[i][j] + Math.min(best(g, i + 1, j, memo), best(g, i, j + 1, memo));
        return memo[i][j] = res;
    }
}
*/

class Solution {
    public int minPathSum(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        int[] dp = new int[n];
        Arrays.fill(dp, Integer.MAX_VALUE);
        dp[0] = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                int fromLeft = j > 0 ? dp[j - 1] : Integer.MAX_VALUE;
                dp[j] = grid[i][j] + Math.min(dp[j], fromLeft);
            }
        }
        return dp[n - 1];
    }
}
