/*
Brute Force

public class Solution {
    public int Jump(int[] nums) {
        return Go(nums, 0);
    }
    int Go(int[] nums, int i) {
        if (i >= nums.Length - 1) return 0;
        int best = 1000000000;
        for (int s = 1; s <= nums[i]; s++) best = Math.Min(best, 1 + Go(nums, i + s));
        return best;
    }
}
*/

/*
Better Approach

public class Solution {
    public int Jump(int[] nums) {
        int n = nums.Length;
        int[] dp = new int[n];
        Array.Fill(dp, 1000000000);
        dp[n - 1] = 0;
        for (int i = n - 2; i >= 0; i--)
            for (int s = 1; s <= nums[i] && i + s < n; s++)
                dp[i] = Math.Min(dp[i], 1 + dp[i + s]);
        return dp[0];
    }
}
*/

public class Solution {
    public int Jump(int[] nums) {
        int jumps = 0, end = 0, far = 0;
        for (int i = 0; i + 1 < nums.Length; i++) {
            far = Math.Max(far, i + nums[i]);
            if (i == end) {
                jumps++;
                end = far;
            }
        }
        return jumps;
    }
}
