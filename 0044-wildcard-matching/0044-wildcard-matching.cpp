/*
Brute Force

class Solution {
public:
    bool go(const string& s, const string& p, int i, int j) {
        if (j == p.size()) return i == s.size();
        if (p[j] == '*') return go(s, p, i, j + 1) || (i < s.size() && go(s, p, i + 1, j));
        return i < s.size() && (p[j] == '?' || p[j] == s[i]) && go(s, p, i + 1, j + 1);
    }

    bool isMatch(string s, string p) {
        return go(s, p, 0, 0);
    }
};
*/

/*
Better Approach

class Solution {
public:
    bool isMatch(string s, string p) {
        int m = s.size(), n = p.size();
        vector<vector<bool>> dp(m + 1, vector<bool>(n + 1, false));
        dp[0][0] = true;
        for (int j = 1; j <= n; j++) dp[0][j] = dp[0][j - 1] && p[j - 1] == '*';
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (p[j - 1] == '*') dp[i][j] = dp[i][j - 1] || dp[i - 1][j];
                else dp[i][j] = dp[i - 1][j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1]);
            }
        }
        return dp[m][n];
    }
};
*/

class Solution {
public:
    bool isMatch(string s, string p) {
        int i = 0, j = 0, star = -1, mark = 0;
        while (i < s.size()) {
            if (j < p.size() && (p[j] == '?' || p[j] == s[i])) {
                i++;
                j++;
            } else if (j < p.size() && p[j] == '*') {
                star = j++;
                mark = i;
            } else if (star != -1) {
                j = star + 1;
                i = ++mark;
            } else {
                return false;
            }
        }
        while (j < p.size() && p[j] == '*') j++;
        return j == p.size();
    }
};
