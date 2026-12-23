/*
Brute Force

class Solution {
    public int minFallingPathSum(int[][] matrix) {
        int n = matrix.length, ans = Integer.MAX_VALUE;
        for (int j = 0; j < n; j++) ans = Math.min(ans, fall(matrix, 0, j));
        return ans;
    }

    int fall(int[][] a, int i, int j) {
        int n = a.length;
        if (j < 0 || j >= n) return Integer.MAX_VALUE;
        if (i == n - 1) return a[i][j];
        int best = Math.min(fall(a, i + 1, j - 1), Math.min(fall(a, i + 1, j), fall(a, i + 1, j + 1)));
        return a[i][j] + best;
    }
}
*/

/*
Better Approach

class Solution {
    public int minFallingPathSum(int[][] matrix) {
        int n = matrix.length, ans = Integer.MAX_VALUE;
        Integer[][] memo = new Integer[n][n];
        for (int j = 0; j < n; j++) ans = Math.min(ans, fall(matrix, 0, j, memo));
        return ans;
    }

    int fall(int[][] a, int i, int j, Integer[][] memo) {
        int n = a.length;
        if (j < 0 || j >= n) return Integer.MAX_VALUE;
        if (i == n - 1) return a[i][j];
        if (memo[i][j] != null) return memo[i][j];
        int best = Math.min(fall(a, i + 1, j - 1, memo), Math.min(fall(a, i + 1, j, memo), fall(a, i + 1, j + 1, memo)));
        return memo[i][j] = a[i][j] + best;
    }
}
*/

class Solution {
    public int minFallingPathSum(int[][] matrix) {
        int n = matrix.length;
        int[] dp = matrix[0].clone();
        for (int i = 1; i < n; i++) {
            int[] cur = new int[n];
            for (int j = 0; j < n; j++) {
                int best = dp[j];
                if (j > 0) best = Math.min(best, dp[j - 1]);
                if (j < n - 1) best = Math.min(best, dp[j + 1]);
                cur[j] = matrix[i][j] + best;
            }
            dp = cur;
        }
        int ans = Integer.MAX_VALUE;
        for (int v : dp) ans = Math.min(ans, v);
        return ans;
    }
}
