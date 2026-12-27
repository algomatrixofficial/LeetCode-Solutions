/*
Brute Force

class Solution {
    public int jump(int[] nums) {
        return go(nums, 0);
    }
    int go(int[] nums, int i) {
        if (i >= nums.length - 1) return 0;
        int best = 1000000000;
        for (int s = 1; s <= nums[i]; s++) best = Math.min(best, 1 + go(nums, i + s));
        return best;
    }
}
*/

/*
Better Approach

class Solution {
    public int jump(int[] nums) {
        int n = nums.length;
        int[] dp = new int[n];
        Arrays.fill(dp, 1000000000);
        dp[n - 1] = 0;
        for (int i = n - 2; i >= 0; i--)
            for (int s = 1; s <= nums[i] && i + s < n; s++)
                dp[i] = Math.min(dp[i], 1 + dp[i + s]);
        return dp[0];
    }
}
*/

class Solution {
    public int jump(int[] nums) {
        int jumps = 0, end = 0, far = 0;
        for (int i = 0; i + 1 < nums.length; i++) {
            far = Math.max(far, i + nums[i]);
            if (i == end) {
                jumps++;
                end = far;
            }
        }
        return jumps;
    }
}
