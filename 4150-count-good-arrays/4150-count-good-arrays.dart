/*
Brute Force

class Solution {
  int go(List<int> nums, int i, int prev) {
    if (i == nums.length) return 1;
    int total = 0;
    for (int v = 1; v <= nums[i]; v++)
      if (i == 0 || (v - prev).abs() <= 1) total = (total + go(nums, i + 1, v)) % 1000000007;
    return total;
  }

  int countGoodArrays(List<int> nums) {
    return go(nums, 0, 0);
  }
}
*/

class Solution {
  int countGoodArrays(List<int> nums) {
    const MOD = 1000000007;
    List<int> dp = List.filled(102, 0);
    for (int v = 1; v <= nums[0]; v++) dp[v] = 1;
    for (int i = 1; i < nums.length; i++) {
      List<int> nd = List.filled(102, 0);
      for (int v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
      dp = nd;
    }
    int total = 0;
    for (int x in dp) total = (total + x) % MOD;
    return total;
  }
}
