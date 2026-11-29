/*
Brute Force

class Solution {
  bool isMatch(String s, String p) {
    bool match(int i, int j) {
      if (j == p.length) return i == s.length;
      bool first = i < s.length && (p[j] == s[i] || p[j] == '.');
      if (j + 1 < p.length && p[j + 1] == '*') return match(i, j + 2) || (first && match(i + 1, j));
      return first && match(i + 1, j + 1);
    }
    return match(0, 0);
  }
}
*/

/*
Better Approach

class Solution {
  bool isMatch(String s, String p) {
    List<List<bool?>> memo = List.generate(s.length + 1, (_) => List<bool?>.filled(p.length + 1, null));
    bool match(int i, int j) {
      if (memo[i][j] != null) return memo[i][j]!;
      bool ans;
      if (j == p.length) {
        ans = i == s.length;
      } else {
        bool first = i < s.length && (p[j] == s[i] || p[j] == '.');
        if (j + 1 < p.length && p[j + 1] == '*') ans = match(i, j + 2) || (first && match(i + 1, j));
        else ans = first && match(i + 1, j + 1);
      }
      memo[i][j] = ans;
      return ans;
    }
    return match(0, 0);
  }
}
*/

class Solution {
  bool isMatch(String s, String p) {
    int m = s.length, n = p.length;
    List<List<bool>> dp = List.generate(m + 1, (_) => List<bool>.filled(n + 2, false));
    dp[m][n] = true;
    for (int i = m; i >= 0; i--) {
      for (int j = n - 1; j >= 0; j--) {
        bool first = i < m && (p[j] == s[i] || p[j] == '.');
        if (j + 1 < n && p[j + 1] == '*') {
          dp[i][j] = dp[i][j + 2] || (first && dp[i + 1][j]);
        } else {
          dp[i][j] = first && dp[i + 1][j + 1];
        }
      }
    }
    return dp[0][0];
  }
}
