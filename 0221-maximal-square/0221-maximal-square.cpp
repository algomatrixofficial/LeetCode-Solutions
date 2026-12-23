/*
Brute Force

class Solution {
public:
    int maximalSquare(vector<vector<char>>& matrix) {
        int m = matrix.size(), n = matrix[0].size(), best = 0;
        for (int i = 0; i < m; i++) {
            for (int j = 0; j < n; j++) {
                int k = 0;
                while (i + k < m && j + k < n && allOnes(matrix, i, j, k)) k++;
                best = max(best, k);
            }
        }
        return best * best;
    }

    bool allOnes(vector<vector<char>>& a, int i, int j, int k) {
        for (int t = 0; t <= k; t++) {
            if (a[i + k][j + t] != '1' || a[i + t][j + k] != '1') return false;
        }
        return true;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int maximalSquare(vector<vector<char>>& matrix) {
        int m = matrix.size(), n = matrix[0].size(), best = 0;
        vector<vector<int>> dp(m + 1, vector<int>(n + 1, 0));
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (matrix[i - 1][j - 1] == '1') {
                    dp[i][j] = 1 + min({dp[i - 1][j], dp[i][j - 1], dp[i - 1][j - 1]});
                    best = max(best, dp[i][j]);
                }
            }
        }
        return best * best;
    }
};
*/

class Solution {
public:
    int maximalSquare(vector<vector<char>>& matrix) {
        int n = matrix[0].size(), best = 0;
        vector<int> dp(n + 1, 0);
        for (auto& row : matrix) {
            int diag = 0;
            for (int j = 1; j <= n; j++) {
                int up = dp[j];
                dp[j] = row[j - 1] == '1' ? 1 + min({up, dp[j - 1], diag}) : 0;
                best = max(best, dp[j]);
                diag = up;
            }
        }
        return best * best;
    }
};
