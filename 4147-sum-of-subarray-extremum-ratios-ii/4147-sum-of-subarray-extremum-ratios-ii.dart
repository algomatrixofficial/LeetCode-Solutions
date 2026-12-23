/*
Brute Force

class Solution {
  double extremumRatioSum(List<int> nums) {
    int n = nums.length;
    double total = 0;
    for (int i = 0; i < n; i++) {
      int mx = nums[i], mn = nums[i];
      for (int j = i; j < n; j++) {
        if (nums[j] > mx) mx = nums[j];
        if (nums[j] < mn) mn = nums[j];
        total += mx / mn;
      }
    }
    return total;
  }
}
*/

class Solution {
  List<int> a = [];

  double solve(int lo, int hi) {
    if (lo == hi) return 1.0;
    int mid = (lo + hi) ~/ 2;
    double res = solve(lo, mid) + solve(mid + 1, hi);
    int m = hi - mid;
    List<int> rmx = List.filled(m, 0), rmn = List.filled(m, 0);
    List<double> pmx = List.filled(m + 1, 0.0), pinv = List.filled(m + 1, 0.0), prat = List.filled(m + 1, 0.0);
    int cx = 0, cn = 1 << 30;
    for (int t = 0; t < m; t++) {
      int v = a[mid + 1 + t];
      if (v > cx) cx = v;
      if (v < cn) cn = v;
      rmx[t] = cx;
      rmn[t] = cn;
      pmx[t + 1] = pmx[t] + cx;
      pinv[t + 1] = pinv[t] + 1.0 / cn;
      prat[t + 1] = prat[t] + cx / cn;
    }
    int p1 = 0, p2 = 0, lx = 0, ln = 1 << 30;
    for (int i = mid; i >= lo; i--) {
      if (a[i] > lx) lx = a[i];
      if (a[i] < ln) ln = a[i];
      while (p1 < m && rmx[p1] <= lx) p1++;
      while (p2 < m && rmn[p2] >= ln) p2++;
      int x = p1 < p2 ? p1 : p2, y = p1 < p2 ? p2 : p1;
      res += x * lx / ln;
      res += p1 < p2 ? (pmx[y] - pmx[x]) / ln : lx.toDouble() * (pinv[y] - pinv[x]);
      res += prat[m] - prat[y];
    }
    return res;
  }

  double extremumRatioSum(List<int> nums) {
    a = nums;
    return solve(0, nums.length - 1);
  }
}
