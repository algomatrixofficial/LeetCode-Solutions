/*
Brute Force

class Solution {
public:
    int minPathSum(vector<vector<int>>& grid) {
        return best(grid, 0, 0);
    }

    int best(vector<vector<int>>& g, int i, int j) {
        int m = g.size(), n = g[0].size();
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (i == m - 1) return g[i][j] + best(g, i, j + 1);
        if (j == n - 1) return g[i][j] + best(g, i + 1, j);
        return g[i][j] + min(best(g, i + 1, j), best(g, i, j + 1));
    }
};
*/

/*
Better Approach

class Solution {
public:
    int minPathSum(vector<vector<int>>& grid) {
        vector<vector<int>> memo(grid.size(), vector<int>(grid[0].size(), -1));
        return best(grid, 0, 0, memo);
    }

    int best(vector<vector<int>>& g, int i, int j, vector<vector<int>>& memo) {
        int m = g.size(), n = g[0].size();
        if (i == m - 1 && j == n - 1) return g[i][j];
        if (memo[i][j] != -1) return memo[i][j];
        int res;
        if (i == m - 1) res = g[i][j] + best(g, i, j + 1, memo);
        else if (j == n - 1) res = g[i][j] + best(g, i + 1, j, memo);
        else res = g[i][j] + min(best(g, i + 1, j, memo), best(g, i, j + 1, memo));
        return memo[i][j] = res;
    }
};
*/

class Solution {
public:
    int minPathSum(vector<vector<int>>& grid) {
        int m = grid.size(), n = grid[0].size();
        vector<int> dp(n, INT_MAX);
        dp[0] = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                int fromLeft = j > 0 ? dp[j - 1] : INT_MAX;
                dp[j] = grid[i][j] + min(dp[j], fromLeft);
            }
        }
        return dp[n - 1];
    }
};
