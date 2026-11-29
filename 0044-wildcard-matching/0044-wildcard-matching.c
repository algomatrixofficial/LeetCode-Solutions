/*
Brute Force

bool go(char* s, char* p) {
    if (*p == 0) return *s == 0;
    if (*p == '*') return go(s, p + 1) || (*s && go(s + 1, p));
    return *s && (*p == '?' || *p == *s) && go(s + 1, p + 1);
}

bool isMatch(char* s, char* p) {
    return go(s, p);
}
*/

/*
Better Approach

bool isMatch(char* s, char* p) {
    int m = strlen(s), n = strlen(p);
    bool* dp = calloc((m + 1) * (n + 1), sizeof(bool));
    dp[0] = true;
    for (int j = 1; j <= n; j++) dp[j] = dp[j - 1] && p[j - 1] == '*';
    for (int i = 1; i <= m; i++) {
        for (int j = 1; j <= n; j++) {
            if (p[j - 1] == '*') dp[i * (n + 1) + j] = dp[i * (n + 1) + j - 1] || dp[(i - 1) * (n + 1) + j];
            else dp[i * (n + 1) + j] = dp[(i - 1) * (n + 1) + j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1]);
        }
    }
    bool ans = dp[m * (n + 1) + n];
    free(dp);
    return ans;
}
*/

bool isMatch(char* s, char* p) {
    int i = 0, j = 0, star = -1, mark = 0;
    int m = strlen(s), n = strlen(p);
    while (i < m) {
        if (j < n && (p[j] == '?' || p[j] == s[i])) {
            i++;
            j++;
        } else if (j < n && p[j] == '*') {
            star = j++;
            mark = i;
        } else if (star != -1) {
            j = star + 1;
            i = ++mark;
        } else {
            return false;
        }
    }
    while (j < n && p[j] == '*') j++;
    return j == n;
}
