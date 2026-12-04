/*
Brute Force

class Solution {
    int solve(int[] nums, int i, int k) {
        int n = nums.length;
        if (k == 1) {
            int s = 0;
            for (int j = i; j < n; j++) s += nums[j];
            return s;
        }
        int best = Integer.MAX_VALUE, sum = 0;
        for (int j = i; j <= n - k; j++) {
            sum += nums[j];
            best = Math.min(best, Math.max(sum, solve(nums, j + 1, k - 1)));
        }
        return best;
    }

    public int splitArray(int[] nums, int k) {
        return solve(nums, 0, k);
    }
}
*/

/*
Better Approach

class Solution {
    public int splitArray(int[] nums, int k) {
        int n = nums.length;
        long[] pre = new long[n + 1];
        for (int i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
        long[][] dp = new long[k + 1][n + 1];
        for (long[] row : dp) Arrays.fill(row, Long.MAX_VALUE);
        dp[0][0] = 0;
        for (int p = 1; p <= k; p++) {
            for (int i = 1; i <= n; i++) {
                for (int j = p - 1; j < i; j++) {
                    if (dp[p - 1][j] == Long.MAX_VALUE) continue;
                    dp[p][i] = Math.min(dp[p][i], Math.max(dp[p - 1][j], pre[i] - pre[j]));
                }
            }
        }
        return (int) dp[k][n];
    }
}
*/

class Solution {
    boolean canSplit(int[] nums, int k, long limit) {
        int parts = 1;
        long sum = 0;
        for (int x : nums) {
            if (sum + x > limit) {
                parts++;
                sum = 0;
            }
            sum += x;
        }
        return parts <= k;
    }

    public int splitArray(int[] nums, int k) {
        long lo = 0, hi = 0;
        for (int x : nums) {
            lo = Math.max(lo, x);
            hi += x;
        }
        while (lo < hi) {
            long mid = lo + (hi - lo) / 2;
            if (canSplit(nums, k, mid)) hi = mid;
            else lo = mid + 1;
        }
        return (int) lo;
    }
}
