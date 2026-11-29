/*
Brute Force

public class Solution {
    bool Go(string s, string p, int i, int j) {
        if (j == p.Length) return i == s.Length;
        if (p[j] == '*') return Go(s, p, i, j + 1) || (i < s.Length && Go(s, p, i + 1, j));
        return i < s.Length && (p[j] == '?' || p[j] == s[i]) && Go(s, p, i + 1, j + 1);
    }

    public bool IsMatch(string s, string p) {
        return Go(s, p, 0, 0);
    }
}
*/

/*
Better Approach

public class Solution {
    public bool IsMatch(string s, string p) {
        int m = s.Length, n = p.Length;
        bool[,] dp = new bool[m + 1, n + 1];
        dp[0, 0] = true;
        for (int j = 1; j <= n; j++) dp[0, j] = dp[0, j - 1] && p[j - 1] == '*';
        for (int i = 1; i <= m; i++) {
            for (int j = 1; j <= n; j++) {
                if (p[j - 1] == '*') dp[i, j] = dp[i, j - 1] || dp[i - 1, j];
                else dp[i, j] = dp[i - 1, j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1]);
            }
        }
        return dp[m, n];
    }
}
*/

public class Solution {
    public bool IsMatch(string s, string p) {
        int i = 0, j = 0, star = -1, mark = 0;
        while (i < s.Length) {
            if (j < p.Length && (p[j] == '?' || p[j] == s[i])) {
                i++;
                j++;
            } else if (j < p.Length && p[j] == '*') {
                star = j++;
                mark = i;
            } else if (star != -1) {
                j = star + 1;
                i = ++mark;
            } else {
                return false;
            }
        }
        while (j < p.Length && p[j] == '*') j++;
        return j == p.Length;
    }
}
