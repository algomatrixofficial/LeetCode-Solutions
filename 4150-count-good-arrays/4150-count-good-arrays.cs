/*
Brute Force

public class Solution {
    const int MOD = 1000000007;

    long Go(int[] nums, int i, int prev) {
        if (i == nums.Length) return 1;
        long total = 0;
        for (int v = 1; v <= nums[i]; v++)
            if (i == 0 || Math.Abs(v - prev) <= 1) total = (total + Go(nums, i + 1, v)) % MOD;
        return total;
    }

    public int CountGoodArrays(int[] nums) {
        return (int)Go(nums, 0, 0);
    }
}
*/

public class Solution {
    public int CountGoodArrays(int[] nums) {
        const long MOD = 1000000007;
        long[] dp = new long[102];
        for (int v = 1; v <= nums[0]; v++) dp[v] = 1;
        for (int i = 1; i < nums.Length; i++) {
            long[] nd = new long[102];
            for (int v = 1; v <= nums[i]; v++) nd[v] = (dp[v - 1] + dp[v] + dp[v + 1]) % MOD;
            dp = nd;
        }
        long total = 0;
        for (int v = 1; v <= 100; v++) total = (total + dp[v]) % MOD;
        return (int)total;
    }
}
