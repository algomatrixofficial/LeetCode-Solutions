/*
Brute Force

class Solution {
  int splitArray(List<int> nums, int k) {
    int n = nums.length;
    int solve(int i, int k) {
      if (k == 1) return nums.sublist(i).fold(0, (a, b) => a + b);
      int best = 1 << 62, sum = 0;
      for (int j = i; j <= n - k; j++) {
        sum += nums[j];
        int rest = solve(j + 1, k - 1);
        int cur = sum > rest ? sum : rest;
        if (cur < best) best = cur;
      }
      return best;
    }
    return solve(0, k);
  }
}
*/

/*
Better Approach

class Solution {
  int splitArray(List<int> nums, int k) {
    int n = nums.length;
    List<int> pre = List.filled(n + 1, 0);
    for (int i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
    int inf = 1 << 62;
    List<List<int>> dp = List.generate(k + 1, (_) => List.filled(n + 1, inf));
    dp[0][0] = 0;
    for (int p = 1; p <= k; p++) {
      for (int i = 1; i <= n; i++) {
        for (int j = p - 1; j < i; j++) {
          if (dp[p - 1][j] == inf) continue;
          int seg = pre[i] - pre[j];
          int cur = dp[p - 1][j] > seg ? dp[p - 1][j] : seg;
          if (cur < dp[p][i]) dp[p][i] = cur;
        }
      }
    }
    return dp[k][n];
  }
}
*/

class Solution {
  int splitArray(List<int> nums, int k) {
    bool canSplit(int limit) {
      int parts = 1, sum = 0;
      for (int x in nums) {
        if (sum + x > limit) {
          parts++;
          sum = 0;
        }
        sum += x;
      }
      return parts <= k;
    }
    int lo = nums.reduce((a, b) => a > b ? a : b);
    int hi = nums.fold(0, (a, b) => a + b);
    while (lo < hi) {
      int mid = (lo + hi) ~/ 2;
      if (canSplit(mid)) {
        hi = mid;
      } else {
        lo = mid + 1;
      }
    }
    return lo;
  }
}
