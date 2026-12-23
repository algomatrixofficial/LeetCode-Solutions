/*
Brute Force

class Solution {
    public int maximalSquare(char[][] matrix) {
        int m = matrix.length, n = matrix[0].length, best = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                int k = 0;
                while (i + k < m && j + k < n && allOnes(matrix, i, j, k)) k++;
                best = Math.max(best, k);
            }
        }
        return best * best;
    }

    boolean allOnes(char[][] a, int i, int j, int k) {
        for (int t = 0; t <= k; t++) {
            if (a[i + k][j + t] != '1' || a[i + t][j + k] != '1') return false;
        }
        return true;
    }
}
*/

/*
Better Approach

class Solution {
    public int maximalSquare(char[][] matrix) {
        int m = matrix.length, n = matrix[0].length, best = 0;
        int[][] dp = new int[m + 1][n + 1];
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + Math.min(dp[i - 1][j], Math.min(dp[i][j - 1], dp[i - 1][j - 1]));
                    best = Math.max(best, dp[i][j]);
                }
            }
        }
        return best * best;
    }
}
*/

class Solution {
    public int maximalSquare(char[][] matrix) {
        int n = matrix[0].length, best = 0;
        int[] dp = new int[n + 1];
        for (char[] row : matrix) {
            int diag = 0;
            for (int j = 1; j <= n; j++) {
                int up = dp[j];
                dp[j] = row[j - 1] == '1' ? 1 + Math.min(up, Math.min(dp[j - 1], diag)) : 0;
                best = Math.max(best, dp[j]);
                diag = up;
            }
        }
        return best * best;
    }
}
