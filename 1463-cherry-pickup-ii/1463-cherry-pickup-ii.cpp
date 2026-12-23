/*
Brute Force

class Solution {
public:
    int cherryPickup(vector<vector<int>>& grid) {
        return best(grid, 0, 0, grid[0].size() - 1);
    }

    int best(vector<vector<int>>& g, int r, int c1, int c2) {
        int m = g.size(), n = g[0].size();
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return INT_MIN;
        int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r == m - 1) return here;
        int next = INT_MIN;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++)
                next = max(next, best(g, r + 1, c1 + d1, c2 + d2));
        return here + next;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int cherryPickup(vector<vector<int>>& grid) {
        int m = grid.size(), n = grid[0].size();
        vector<vector<vector<int>>> memo(m, vector<vector<int>>(n, vector<int>(n, -1)));
        return best(grid, 0, 0, n - 1, memo);
    }

    int best(vector<vector<int>>& g, int r, int c1, int c2, vector<vector<vector<int>>>& memo) {
        int m = g.size(), n = g[0].size();
        if (c1 < 0 || c1 >= n || c2 < 0 || c2 >= n) return INT_MIN;
        if (memo[r][c1][c2] != -1) return memo[r][c1][c2];
        int here = c1 == c2 ? g[r][c1] : g[r][c1] + g[r][c2];
        if (r == m - 1) return memo[r][c1][c2] = here;
        int next = INT_MIN;
        for (int d1 = -1; d1 <= 1; d1++)
            for (int d2 = -1; d2 <= 1; d2++)
                next = max(next, best(g, r + 1, c1 + d1, c2 + d2, memo));
        return memo[r][c1][c2] = here + next;
    }
};
*/

class Solution {
public:
    int cherryPickup(vector<vector<int>>& grid) {
        int m = grid.size(), n = grid[0].size();
        vector<vector<int>> dp(n, vector<int>(n, INT_MIN));
        dp[0][n - 1] = grid[0][0] + (n > 1 ? grid[0][n - 1] : 0);
        for (int r = 1; r < m; r++) {
            vector<vector<int>> nxt(n, vector<int>(n, INT_MIN));
            for (int c1 = 0; c1 < n; c1++) {
                for (int c2 = 0; c2 < n; c2++) {
                    int prev = INT_MIN;
                    for (int d1 = -1; d1 <= 1; d1++)
                        for (int d2 = -1; d2 <= 1; d2++) {
                            int p1 = c1 + d1, p2 = c2 + d2;
                            if (p1 >= 0 && p1 < n && p2 >= 0 && p2 < n) prev = max(prev, dp[p1][p2]);
                        }
                    if (prev == INT_MIN) continue;
                    nxt[c1][c2] = prev + (c1 == c2 ? grid[r][c1] : grid[r][c1] + grid[r][c2]);
                }
            }
            dp = nxt;
        }
        int ans = 0;
        for (auto& row : dp)
            for (int v : row) ans = max(ans, v);
        return ans;
    }
};
