/*
Brute Force

class Solution {
  String findKthBit(int n, int k) {
    String s = "0";
    for (int i = 2; i <= n; i++) {
      StringBuffer inv = StringBuffer();
      for (int j = s.length - 1; j >= 0; j--) {
        inv.write(s[j] == '0' ? '1' : '0');
      }
      s = s + "1" + inv.toString();
    }
    return s[k - 1];
  }
}
*/

/*
Better Approach

class Solution {
  String findKthBit(int n, int k) {
    if (n == 1) return "0";
    int mid = 1 << (n - 1);
    if (k == mid) return "1";
    if (k < mid) return findKthBit(n - 1, k);
    return findKthBit(n - 1, 2 * mid - k) == "0" ? "1" : "0";
  }
}
*/

class Solution {
  String findKthBit(int n, int k) {
    if (k & 1 == 1) return ((k >> 1) & 1).toString();
    int odd = k ~/ (k & -k);
    return (1 - ((odd >> 1) & 1)).toString();
  }
}
