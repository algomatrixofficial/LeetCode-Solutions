/*
Brute Force

class Solution {
public:
    int minFallingPathSum(vector<vector<int>>& matrix) {
        int n = matrix.size(), ans = INT_MAX;
        for (int j = 0; j < n; j++) ans = min(ans, fall(matrix, 0, j));
        return ans;
    }

    int fall(vector<vector<int>>& a, int i, int j) {
        int n = a.size();
        if (j < 0 || j >= n) return INT_MAX;
        if (i == n - 1) return a[i][j];
        int best = min({fall(a, i + 1, j - 1), fall(a, i + 1, j), fall(a, i + 1, j + 1)});
        return a[i][j] + best;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int minFallingPathSum(vector<vector<int>>& matrix) {
        int n = matrix.size(), ans = INT_MAX;
        vector<vector<int>> memo(n, vector<int>(n, INT_MIN));
        for (int j = 0; j < n; j++) ans = min(ans, fall(matrix, 0, j, memo));
        return ans;
    }

    int fall(vector<vector<int>>& a, int i, int j, vector<vector<int>>& memo) {
        int n = a.size();
        if (j < 0 || j >= n) return INT_MAX;
        if (i == n - 1) return a[i][j];
        if (memo[i][j] != INT_MIN) return memo[i][j];
        int best = min({fall(a, i + 1, j - 1, memo), fall(a, i + 1, j, memo), fall(a, i + 1, j + 1, memo)});
        return memo[i][j] = a[i][j] + best;
    }
};
*/

class Solution {
public:
    int minFallingPathSum(vector<vector<int>>& matrix) {
        int n = matrix.size();
        vector<int> dp(matrix[0]);
        for (int i = 1; i < n; i++) {
            vector<int> cur(n);
            for (int j = 0; j < n; j++) {
                int best = dp[j];
                if (j > 0) best = min(best, dp[j - 1]);
                if (j < n - 1) best = min(best, dp[j + 1]);
                cur[j] = matrix[i][j] + best;
            }
            dp = cur;
        }
        return *min_element(dp.begin(), dp.end());
    }
};
