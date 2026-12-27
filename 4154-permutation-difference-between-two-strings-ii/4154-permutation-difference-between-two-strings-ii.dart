/*
Brute Force

class Solution {
  int findPermutationDifference(String s, String t) {
    int n = s.length;
    List<bool> used = List.filled(n, false);
    int total = 0;
    for (int i = 0; i < n; i++) {
      for (int j = 0; j < n; j++) {
        if (!used[j] && t.codeUnitAt(j) == s.codeUnitAt(i)) {
          used[j] = true;
          total += (i - j).abs();
          break;
        }
      }
    }
    return total;
  }
}
*/

class Solution {
  int findPermutationDifference(String s, String t) {
    int n = s.length;
    List<int> cnt = List.filled(27, 0);
    for (int j = 0; j < n; j++) cnt[t.codeUnitAt(j) - 96]++;
    for (int c = 0; c < 26; c++) cnt[c + 1] += cnt[c];
    List<int> pos = List.filled(n, 0);
    List<int> fill = List.from(cnt);
    for (int j = 0; j < n; j++) pos[fill[t.codeUnitAt(j) - 97]++] = j;
    List<int> ptr = List.from(cnt);
    int total = 0;
    for (int i = 0; i < n; i++) total += (i - pos[ptr[s.codeUnitAt(i) - 97]++]).abs();
    return total;
  }
}
