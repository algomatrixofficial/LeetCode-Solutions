/*
Brute Force

class Solution {
  String getPermutation(int n, int k) {
    List<int> s = List.generate(n, (i) => i + 1);
    for (int t = 1; t < k; t++) {
      int i = n - 2;
      while (i >= 0 && s[i] >= s[i + 1]) i--;
      int j = n - 1;
      while (s[j] <= s[i]) j--;
      int c = s[i];
      s[i] = s[j];
      s[j] = c;
      List<int> tail = s.sublist(i + 1).reversed.toList();
      s.setRange(i + 1, n, tail);
    }
    return s.join();
  }
}
*/

/*
Better Approach

class Solution {
  String getPermutation(int n, int k) {
    int count = 0;
    List<bool> used = List.filled(n + 1, false);
    List<int> cur = [];
    bool dfs() {
      if (cur.length == n) return ++count == k;
      for (int d = 1; d <= n; d++) {
        if (used[d]) continue;
        used[d] = true;
        cur.add(d);
        if (dfs()) return true;
        cur.removeLast();
        used[d] = false;
      }
      return false;
    }
    dfs();
    return cur.join();
  }
}
*/

class Solution {
  String getPermutation(int n, int k) {
    List<int> fact = List.filled(n + 1, 1);
    for (int i = 1; i <= n; i++) fact[i] = fact[i - 1] * i;
    List<int> digits = List.generate(n, (i) => i + 1);
    k--;
    StringBuffer sb = StringBuffer();
    for (int i = n; i >= 1; i--) {
      int idx = k ~/ fact[i - 1];
      k %= fact[i - 1];
      sb.write(digits.removeAt(idx));
    }
    return sb.toString();
  }
}
