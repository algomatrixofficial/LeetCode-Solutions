/*
Brute Force

public class Solution {
    public int MinFallingPathSum(int[][] matrix) {
        int n = matrix.Length, ans = int.MaxValue;
        for (int j = 0; j < n; j++) ans = Math.Min(ans, Fall(matrix, 0, j));
        return ans;
    }

    int Fall(int[][] a, int i, int j) {
        int n = a.Length;
        if (j < 0 || j >= n) return int.MaxValue;
        if (i == n - 1) return a[i][j];
        int best = Math.Min(Fall(a, i + 1, j - 1), Math.Min(Fall(a, i + 1, j), Fall(a, i + 1, j + 1)));
        return a[i][j] + best;
    }
}
*/

/*
Better Approach

public class Solution {
    public int MinFallingPathSum(int[][] matrix) {
        int n = matrix.Length, ans = int.MaxValue;
        int?[,] memo = new int?[n, n];
        for (int j = 0; j < n; j++) ans = Math.Min(ans, Fall(matrix, 0, j, memo));
        return ans;
    }

    int Fall(int[][] a, int i, int j, int?[,] memo) {
        int n = a.Length;
        if (j < 0 || j >= n) return int.MaxValue;
        if (i == n - 1) return a[i][j];
        if (memo[i, j].HasValue) return memo[i, j].Value;
        int best = Math.Min(Fall(a, i + 1, j - 1, memo), Math.Min(Fall(a, i + 1, j, memo), Fall(a, i + 1, j + 1, memo)));
        memo[i, j] = a[i][j] + best;
        return memo[i, j].Value;
    }
}
*/

public class Solution {
    public int MinFallingPathSum(int[][] matrix) {
        int n = matrix.Length;
        int[] dp = (int[])matrix[0].Clone();
        for (int i = 1; i < n; i++) {
            int[] cur = new int[n];
            for (int j = 0; j < n; j++) {
                int best = dp[j];
                if (j > 0) best = Math.Min(best, dp[j - 1]);
                if (j < n - 1) best = Math.Min(best, dp[j + 1]);
                cur[j] = matrix[i][j] + best;
            }
            dp = cur;
        }
        return dp.Min();
    }
}
