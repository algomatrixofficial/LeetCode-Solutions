/*
Brute Force

class Solution {
  int extremumRatioSum(List<int> nums) {
    int n = nums.length;
    int total = 0;
    for (int i = 0; i < n; i++) {
      int mx = nums[i], mn = nums[i];
      for (int j = i; j < n; j++) {
        if (nums[j] > mx) mx = nums[j];
        if (nums[j] < mn) mn = nums[j];
        total += mx ~/ mn;
      }
    }
    return total;
  }
}
*/

class Solution {
  int extremumRatioSum(List<int> a) {
    int n = a.length;
    List<List<int>> sp = [List<int>.from(a)];
    for (int j = 1; (1 << j) <= n; j++) {
      List<int> prev = sp[j - 1];
      int h = 1 << (j - 1);
      sp.add(List<int>.generate(n - (1 << j) + 1, (i) => prev[i] > prev[i + h] ? prev[i] : prev[i + h]));
    }
    List<int> lg = List<int>.filled(n + 1, 0);
    for (int i = 2; i <= n; i++) lg[i] = lg[i >> 1] + 1;
    int rmax(int l, int r) {
      int k = lg[r - l + 1];
      int x = sp[k][l], y = sp[k][r - (1 << k) + 1];
      return x > y ? x : y;
    }
    List<int> pl = List<int>.filled(n, -1), nr = List<int>.filled(n, n), st = [];
    for (int i = 0; i < n; i++) {
      while (st.isNotEmpty && a[st.last] > a[i]) nr[st.removeLast()] = i;
      pl[i] = st.isEmpty ? -1 : st.last;
      st.add(i);
    }
    int total = 0;
    for (int i = 0; i < n; i++) {
      int v = a[i], L = pl[i], R = nr[i];
      int tot = (i - L) * (R - i);
      total += tot;
      int lmax = i - 1 > L ? rmax(L + 1, i - 1) : 0;
      int rmx = R - 1 > i ? rmax(i + 1, R - 1) : 0;
      int top = lmax > rmx ? lmax : rmx;
      int p = i - 1, q = i + 1;
      for (int x = 2 * v; x <= top; x += v) {
        int lp = L, rq = R;
        if (x <= lmax) {
          int b = 0;
          while (p - (1 << b) + 1 > L && sp[b][p - (1 << b) + 1] < x) {
            p -= 1 << b;
            b++;
          }
          while (b > 0) {
            b--;
            int s = p - (1 << b) + 1;
            if (s > L && sp[b][s] < x) p = s - 1;
          }
          lp = p;
        }
        if (x <= rmx) {
          int b = 0;
          while (q + (1 << b) - 1 < R && sp[b][q] < x) {
            q += 1 << b;
            b++;
          }
          while (b > 0) {
            b--;
            if (q + (1 << b) - 1 < R && sp[b][q] < x) q += 1 << b;
          }
          rq = q;
        }
        total += tot - (i - lp) * (rq - i);
      }
    }
    return total;
  }
}
