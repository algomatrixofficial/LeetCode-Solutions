/*
Brute Force

class Solution {
    final int MOD = 1_000_000_007;

    long go(int[] nums, int i, int prev) {
        if (i == nums.length) return 1;
        long total = 0;
        for (int v = 1; v <= nums[i]; v++)
            if (i == 0 || Math.abs(v - prev) <= 1) total = (total + go(nums, i + 1, v)) % MOD;
        return total;
    }

    public int countGoodArrays(int[] nums) {
        return (int) go(nums, 0, 0);
    }
}
*/

class Solution {
    public int countGoodArrays(int[] nums) {
        final long MOD = 1_000_000_007L;
        long[] dp = new long[102];
        for (int v = 1; v <= nums[0]; v++) dp[v] = 1;
        for (int i = 1; i < nums.length; i++) {
            long[] nd = new long[102];
            for (int v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
            dp = nd;
        }
        long total = 0;
        for (int v = 1; v <= 100; v++) total = (total + dp[v]) % MOD;
        return (int) total;
    }
}
