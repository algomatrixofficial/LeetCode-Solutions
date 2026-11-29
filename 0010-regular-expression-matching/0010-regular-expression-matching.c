/*
Brute Force

bool match(char* s, char* p) {
    if (*p == 0) return *s == 0;
    bool first = *s && (*p == *s || *p == '.');
    if (p[1] == '*') return match(s, p + 2) || (first && match(s + 1, p));
    return first && match(s + 1, p + 1);
}

bool isMatch(char* s, char* p) {
    return match(s, p);
}
*/

/*
Better Approach

int memo[25][25];

bool go(char* s, char* p, int i, int j, int m, int n) {
    if (memo[i][j]) return memo[i][j] == 1;
    bool ans;
    if (j == n) {
        ans = i == m;
    } else {
        bool first = i < m && (p[j] == s[i] || p[j] == '.');
        if (j + 1 < n && p[j + 1] == '*') ans = go(s, p, i, j + 2, m, n) || (first && go(s, p, i + 1, j, m, n));
        else ans = first && go(s, p, i + 1, j + 1, m, n);
    }
    memo[i][j] = ans ? 1 : 2;
    return ans;
}

bool isMatch(char* s, char* p) {
    memset(memo, 0, sizeof(memo));
    return go(s, p, 0, 0, strlen(s), strlen(p));
}
*/

bool isMatch(char* s, char* p) {
    int m = strlen(s), n = strlen(p);
    bool dp[m + 1][n + 2];
    memset(dp, 0, sizeof(dp));
    dp[m][n] = true;
    for (int i = m; i >= 0; i--) {
        for (int j = n - 1; j >= 0; j--) {
            bool first = i < m && (p[j] == s[i] || p[j] == '.');
            if (j + 1 < n && p[j + 1] == '*') dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j]);
            else dp[i][j] = first && dp[i + 1][j + 1];
        }
    }
    return dp[0][0];
}
