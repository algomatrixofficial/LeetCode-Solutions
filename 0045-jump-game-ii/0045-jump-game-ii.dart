/*
Brute Force

class Solution {
  int jump(List<int> nums) {
    int n = nums.length;
    int go(int i) {
      if (i >= n - 1) return 0;
      int best = 1000000000;
      for (int s = 1; s <= nums[i]; s++) {
        int v = 1 + go(i + s);
        if (v < best) best = v;
      }
      return best;
    }
    return go(0);
  }
}
*/

/*
Better Approach

class Solution {
  int jump(List<int> nums) {
    int n = nums.length;
    List<int> dp = List.filled(n, 1000000000);
    dp[n - 1] = 0;
    for (int i = n - 2; i >= 0; i--)
      for (int s = 1; s <= nums[i] && i + s < n; s++)
        if (1 + dp[i + s] < dp[i]) dp[i] = 1 + dp[i + s];
    return dp[0];
  }
}
*/

class Solution {
  int jump(List<int> nums) {
    int jumps = 0, end = 0, far = 0;
    for (int i = 0; i + 1 < nums.length; i++) {
      if (i + nums[i] > far) far = i + nums[i];
      if (i == end) {
        jumps++;
        end = far;
      }
    }
    return jumps;
  }
}
