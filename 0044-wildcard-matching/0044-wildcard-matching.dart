/*
Brute Force

class Solution {
  bool isMatch(String s, String p) {
    bool go(int i, int j) {
      if (j == p.length) return i == s.length;
      if (p[j] == '*') return go(i, j + 1) || (i < s.length && go(i + 1, j));
      return i < s.length && (p[j] == '?' || p[j] == s[i]) && go(i + 1, j + 1);
    }
    return go(0, 0);
  }
}
*/

/*
Better Approach

class Solution {
  bool isMatch(String s, String p) {
    int m = s.length, n = p.length;
    List<List<bool>> dp = List.generate(m + 1, (_) => List<bool>.filled(n + 1, false));
    dp[0][0] = true;
    for (int j = 1; j <= n; j++) dp[0][j] = dp[0][j - 1] && p[j - 1] == '*';
    for (int i = 1; i <= m; i++) {
      for (int j = 1; j <= n; j++) {
        if (p[j - 1] == '*') {
          dp[i][j] = dp[i][j - 1] || dp[i - 1][j];
        } else {
          dp[i][j] = dp[i - 1][j - 1] && (p[j - 1] == '?' || p[j - 1] == s[i - 1]);
        }
      }
    }
    return dp[m][n];
  }
}
*/

class Solution {
  bool isMatch(String s, String p) {
    int i = 0, j = 0, star = -1, mark = 0;
    while (i < s.length) {
      if (j < p.length && (p[j] == '?' || p[j] == s[i])) {
        i++;
        j++;
      } else if (j < p.length && p[j] == '*') {
        star = j++;
        mark = i;
      } else if (star != -1) {
        j = star + 1;
        i = ++mark;
      } else {
        return false;
      }
    }
    while (j < p.length && p[j] == '*') j++;
    return j == p.length;
  }
}
