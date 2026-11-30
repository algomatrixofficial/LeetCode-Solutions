/*
Brute Force

class Solution {
  int countDigitOne(int n) {
    int count = 0;
    for (int i = 1; i <= n; i++) {
      for (int x = i; x > 0; x ~/= 10) {
        if (x % 10 == 1) count++;
      }
    }
    return count;
  }
}
*/

/*
Better Approach

class Solution {
  int countDigitOne(int n) {
    if (n <= 0) return 0;
    if (n < 10) return 1;
    int p = 1;
    while (p * 10 <= n) p *= 10;
    int first = n ~/ p, rest = n % p;
    int lead = first == 1 ? rest + 1 : p;
    return lead + first * countDigitOne(p - 1) + countDigitOne(rest);
  }
}
*/

class Solution {
  int countDigitOne(int n) {
    int count = 0;
    for (int m = 1; m <= n; m *= 10) {
      int a = n ~/ m, b = n % m;
      count += (a + 8) ~/ 10 * m + (a % 10 == 1 ? b + 1 : 0);
    }
    return count;
  }
}
