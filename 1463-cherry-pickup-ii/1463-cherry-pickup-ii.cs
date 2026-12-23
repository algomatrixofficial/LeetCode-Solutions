/*
Brute Force

public class Solution {
    public int CherryPickup(int[][] grid) {
        return Best(grid, 0, 0, grid[0].Length - 1);
    }

    int Best(int[][] g, int r, int c1, int c2) {
        int m = g.Length, n = g[0].Length;
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return int.MinValue;
        int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r == m - 1) return here;
        int next = int.MinValue;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++)
                next = Math.Max(next, Best(g, r + 1, c1 + d1, c2 + d2));
        return here + next;
    }
}
*/

/*
Better Approach

public class Solution {
    public int CherryPickup(int[][] grid) {
        int m = grid.Length, n = grid[0].Length;
        int?[,,] memo = new int?[m, n, n];
        return Best(grid, 0, 0, n - 1, memo);
    }

    int Best(int[][] g, int r, int c1, int c2, int?[,,] memo) {
        int m = g.Length, n = g[0].Length;
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return int.MinValue;
        if (memo[r, c1, c2].HasValue) return memo[r, c1, c2].Value;
        int res = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r < m - 1) {
            int next = int.MinValue;
            for (int d1 = -1; d1 <= 1; d1++)
                for (int d2 = -1; d2 <= 1; d2++)
                    next = Math.Max(next, Best(g, r + 1, c1 + d1, c2 + d2, memo));
            res += next;
        }
        memo[r, c1, c2] = res;
        return res;
    }
}
*/

public class Solution {
    public int CherryPickup(int[][] grid) {
        int m = grid.Length, n = grid[0].Length;
        int[,] dp = new int[n, n];
        for (int a = 0; a < n; a++) for (int b = 0; b < n; b++) dp[a, b] = int.MinValue;
        dp[0, n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
        for (int r = 1; r < m; r++) {
            int[,] nxt = new int[n, n];
            for (int c1 = 0; c1 < n; c1++) {
                for (int c2 = 0; c2 < n; c2++) {
                    int prev = int.MinValue;
                    for (int p1 = c1 - 1; p1 <= c1 + 1; p1++)
                        for (int p2 = c2 - 1; p2 <= c2 + 1; p2++)
                            if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n) prev = Math.Max(prev, dp[p1, p2]);
                    nxt[c1, c2] = prev == int.MinValue ? int.MinValue : prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
                }
            }
            dp = nxt;
        }
        int ans = 0;
        foreach (int v in dp) ans = Math.Max(ans, v);
        return ans;
    }
}
