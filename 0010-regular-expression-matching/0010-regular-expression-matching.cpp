/*
Brute Force

class Solution {
public:
    bool match(const string& s, const string& p, int i, int j) {
        if (j == p.size()) return i == s.size();
        bool first = i < s.size() && (p[j] == s[i] || p[j] == '.');
        if (j + 1 < p.size() && p[j + 1] == '*')
            return match(s, p, i, j + 2) || (first && match(s, p, i + 1, j));
        return first && match(s, p, i + 1, j + 1);
    }

    bool isMatch(string s, string p) {
        return match(s, p, 0, 0);
    }
};
*/

/*
Better Approach

class Solution {
public:
    vector<vector<int>> memo;

    bool match(const string& s, const string& p, int i, int j) {
        if (memo[i][j] != -1) return memo[i][j];
        bool ans;
        if (j == p.size()) {
            ans = i == s.size();
        } else {
            bool first = i < s.size() && (p[j] == s[i] || p[j] == '.');
            if (j + 1 < p.size() && p[j + 1] == '*')
                ans = match(s, p, i, j + 2) || (first && match(s, p, i + 1, j));
            else
                ans = first && match(s, p, i + 1, j + 1);
        }
        memo[i][j] = ans;
        return ans;
    }

    bool isMatch(string s, string p) {
        memo.assign(s.size() + 1, vector<int>(p.size() + 1, -1));
        return match(s, p, 0, 0);
    }
};
*/

class Solution {
public:
    bool isMatch(string s, string p) {
        int m = s.size(), n = p.size();
        vector<vector<bool>> dp(m + 1, vector<bool>(n + 1, false));
        dp[m][n] = true;
        for (int i = m; i >= 0; i--) {
            for (int j = n - 1; j >= 0; j--) {
                bool first = i < m && (p[j] == s[i] || p[j] == '.');
                if (j + 1 < n && p[j + 1] == '*')
                    dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j]);
                else
                    dp[i][j] = first && dp[i + 1][j + 1];
            }
        }
        return dp[0][0];
    }
};
