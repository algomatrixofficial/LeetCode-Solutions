/*
Brute Force

class Solution {
    boolean match(String s, String p, int i, int j) {
        if (j == p.length()) return i == s.length();
        boolean first = i < s.length() && (p.charAt(j) == s.charAt(i) || p.charAt(j) == '.');
        if (j + 1 < p.length() && p.charAt(j + 1) == '*')
            return match(s, p, i, j + 2) || (first && match(s, p, i + 1, j));
        return first && match(s, p, i + 1, j + 1);
    }

    public boolean isMatch(String s, String p) {
        return match(s, p, 0, 0);
    }
}
*/

/*
Better Approach

class Solution {
    Boolean[][] memo;

    boolean match(String s, String p, int i, int j) {
        if (memo[i][j] != null) return memo[i][j];
        boolean ans;
        if (j == p.length()) {
            ans = i == s.length();
        } else {
            boolean first = i < s.length() && (p.charAt(j) == s.charAt(i) || p.charAt(j) == '.');
            if (j + 1 < p.length() && p.charAt(j + 1) == '*')
                ans = match(s, p, i, j + 2) || (first && match(s, p, i + 1, j));
            else
                ans = first && match(s, p, i + 1, j + 1);
        }
        memo[i][j] = ans;
        return ans;
    }

    public boolean isMatch(String s, String p) {
        memo = new Boolean[s.length() + 1][p.length() + 1];
        return match(s, p, 0, 0);
    }
}
*/

class Solution {
    public boolean isMatch(String s, String p) {
        int m = s.length(), n = p.length();
        boolean[][] dp = new boolean[m + 1][n + 1];
        dp[m][n] = true;
        for (int i = m; i >= 0; i--) {
            for (int j = n - 1; j >= 0; j--) {
                boolean first = i < m && (p.charAt(j) == s.charAt(i) || p.charAt(j) == '.');
                if (j + 1 < n && p.charAt(j + 1) == '*')
                    dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j]);
                else
                    dp[i][j] = first && dp[i + 1][j + 1];
            }
        }
        return dp[0][0];
    }
}
