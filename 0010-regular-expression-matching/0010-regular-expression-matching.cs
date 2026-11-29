/*
Brute Force

public class Solution {
    bool Match(string s, string p, int i, int j) {
        if (j == p.Length) return i == s.Length;
        bool first = i < s.Length && (p[j] == s[i] || p[j] == '.');
        if (j + 1 < p.Length && p[j + 1] == '*') return Match(s, p, i, j + 2) || (first && Match(s, p, i + 1, j));
        return first && Match(s, p, i + 1, j + 1);
    }

    public bool IsMatch(string s, string p) {
        return Match(s, p, 0, 0);
    }
}
*/

/*
Better Approach

public class Solution {
    int[,] memo;

    bool Match(string s, string p, int i, int j) {
        if (memo[i, j] != 0) return memo[i, j] == 1;
        bool ans;
        if (j == p.Length) {
            ans = i == s.Length;
        } else {
            bool first = i < s.Length && (p[j] == s[i] || p[j] == '.');
            if (j + 1 < p.Length && p[j + 1] == '*') ans = Match(s, p, i, j + 2) || (first && Match(s, p, i + 1, j));
            else ans = first && Match(s, p, i + 1, j + 1);
        }
        memo[i, j] = ans ? 1 : 2;
        return ans;
    }

    public bool IsMatch(string s, string p) {
        memo = new int[s.Length + 1, p.Length + 1];
        return Match(s, p, 0, 0);
    }
}
*/

public class Solution {
    public bool IsMatch(string s, string p) {
        int m = s.Length, n = p.Length;
        bool[,] dp = new bool[m + 1, n + 1];
        dp[m, n] = true;
        for (int i = m; i >= 0; i--) {
            for (int j = n - 1; j >= 0; j--) {
                bool first = i < m && (p[j] == s[i] || p[j] == '.');
                if (j + 1 < n && p[j + 1] == '*') dp[i, j] = dp[i, j + 2] || (first && dp[i + 1, j]);
                else dp[i, j] = first && dp[i + 1, j + 1];
            }
        }
        return dp[0, 0];
    }
}
