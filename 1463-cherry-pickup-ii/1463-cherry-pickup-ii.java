/*
Brute Force

class Solution {
    public int cherryPickup(int[][] grid) {
        return best(grid, 0, 0, grid[0].length - 1);
    }

    int best(int[][] g, int r, int c1, int c2) {
        int m = g.length, n = g[0].length;
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return Integer.MIN_VALUE;
        int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r == m - 1) return here;
        int next = Integer.MIN_VALUE;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++)
                next = Math.max(next, best(g, r + 1, c1 + d1, c2 + d2));
        return here + next;
    }
}
*/

/*
Better Approach

class Solution {
    public int cherryPickup(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        Integer[][][] memo = new Integer[m][n][n];
        return best(grid, 0, 0, n - 1, memo);
    }

    int best(int[][] g, int r, int c1, int c2, Integer[][][] memo) {
        int m = g.length, n = g[0].length;
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return Integer.MIN_VALUE;
        if (memo[r][c1][c2] != null) return memo[r][c1][c2];
        int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r == m - 1) return memo[r][c1][c2] = here;
        int next = Integer.MIN_VALUE;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++)
                next = Math.max(next, best(g, r + 1, c1 + d1, c2 + d2, memo));
        return memo[r][c1][c2] = here + next;
    }
}
*/

class Solution {
    public int cherryPickup(int[][] grid) {
        int m = grid.length, n = grid[0].length;
        int[][] dp = new int[n][n];
        for (int[] row : dp) Arrays.fill(row, Integer.MIN_VALUE);
        dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
        for (int r = 1; r < m; r++) {
            int[][] nxt = new int[n][n];
            for (int[] row : nxt) Arrays.fill(row, Integer.MIN_VALUE);
            for (int c1 = 0; c1 < n; c1++) {
                for (int c2 = 0; c2 < n; c2++) {
                    int prev = Integer.MIN_VALUE;
                    for (int d1 = -1; d1 <= 1; d1++)
                        for (int d2 = -1; d2 <= 1; d2++) {
                            int p1 = c1 + d1, p2 = c2 + d2;
                            if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n) prev = Math.max(prev, dp[p1][p2]);
                        }
                    if (prev == Integer.MIN_VALUE) continue;
                    nxt[c1][c2] = prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
                }
            }
            dp = nxt;
        }
        int ans = 0;
        for (int[] row : dp)
            for (int v : row) ans = Math.max(ans, v);
        return ans;
    }
}
