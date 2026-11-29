/*
Brute Force

class Solution {
  double myPow(double x, int n) {
    if (n < 0) {
      x = 1 / x;
      n = -n;
    }
    double ans = 1;
    for (int i = 0; i < n; i++) ans *= x;
    return ans;
  }
}
*/

/*
Better Approach

class Solution {
  double myPow(double x, int n) {
    if (n < 0) return 1 / myPow(x, -n);
    if (n == 0) return 1;
    double half = myPow(x, n ~/ 2);
    return n % 2 == 1 ? half * half * x : half * half;
  }
}
*/

class Solution {
  double myPow(double x, int n) {
    int e = n.abs();
    double ans = 1;
    while (e > 0) {
      if (e & 1 == 1) ans *= x;
      x *= x;
      e >>= 1;
    }
    return n < 0 ? 1 / ans : ans;
  }
}
