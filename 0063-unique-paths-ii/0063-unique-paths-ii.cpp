/*
Brute Force

class Solution {
public:
    int uniquePathsWithObstacles(vector<vector<int>>& obstacleGrid) {
        return paths(obstacleGrid, 0, 0);
    }

    int paths(vector<vector<int>>& g, int i, int j) {
        int m = g.size(), n = g[0].size();
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        return paths(g, i + 1, j) + paths(g, i, j + 1);
    }
};
*/

/*
Better Approach

class Solution {
public:
    int uniquePathsWithObstacles(vector<vector<int>>& obstacleGrid) {
        int m = obstacleGrid.size(), n = obstacleGrid[0].size();
        vector<vector<int>> memo(m, vector<int>(n, -1));
        return paths(obstacleGrid, 0, 0, memo);
    }

    int paths(vector<vector<int>>& g, int i, int j, vector<vector<int>>& memo) {
        int m = g.size(), n = g[0].size();
        if (i >= m || j >= n || g[i][j] == 1) return 0;
        if (i == m - 1 && j == n - 1) return 1;
        if (memo[i][j] != -1) return memo[i][j];
        return memo[i][j] = paths(g, i + 1, j, memo) + paths(g, i, j + 1, memo);
    }
};
*/

class Solution {
public:
    int uniquePathsWithObstacles(vector<vector<int>>& obstacleGrid) {
        int n = obstacleGrid[0].size();
        vector<long long> dp(n, 0);
        dp[0] = 1;
        for (auto& row : obstacleGrid) {
            for (int j = 0; j < n; j++) {
                if (row[j] == 1) dp[j] = 0;
                else if (j > 0) dp[j] += dp[j - 1];
            }
        }
        return (int)dp[n - 1];
    }
};
