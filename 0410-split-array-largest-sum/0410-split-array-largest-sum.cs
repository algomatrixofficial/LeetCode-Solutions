/*
Brute Force

public class Solution {
    int Solve(int[] nums, int i, int k) {
        int n = nums.Length;
        if (k == 1) {
            int s = 0;
            for (int j = i; j < n; j++) s += nums[j];
            return s;
        }
        int best = int.MaxValue, sum = 0;
        for (int j = i; j <= n - k; j++) {
            sum += nums[j];
            best = Math.Min(best, Math.Max(sum, Solve(nums, j + 1, k - 1)));
        }
        return best;
    }

    public int SplitArray(int[] nums, int k) {
        return Solve(nums, 0, k);
    }
}
*/

/*
Better Approach

public class Solution {
    public int SplitArray(int[] nums, int k) {
        int n = nums.Length;
        long[] pre = new long[n + 1];
        for (int i = 0; i < n; i++) pre[i + 1] = pre[i] + nums[i];
        long[,] dp = new long[k + 1, n + 1];
        for (int p = 0; p <= k; p++)
            for (int i = 0; i <= n; i++)
                dp[p, i] = long.MaxValue;
        dp[0, 0] = 0;
        for (int p = 1; p <= k; p++)
            for (int i = 1; i <= n; i++)
                for (int j = p - 1; j < i; j++)
                    if (dp[p - 1, j] != long.MaxValue) dp[p, i] = Math.Min(dp[p, i], Math.Max(dp[p - 1, j], pre[i] - pre[j]));
        return (int) dp[k, n];
    }
}
*/

public class Solution {
    bool CanSplit(int[] nums, int k, long limit) {
        int parts = 1;
        long sum = 0;
        foreach (int x in nums) {
            if (sum + x > limit) {
                parts++;
                sum = 0;
            }
            sum += x;
        }
        return parts <= k;
    }

    public int SplitArray(int[] nums, int k) {
        long lo = 0, hi = 0;
        foreach (int x in nums) {
            lo = Math.Max(lo, x);
            hi += x;
        }
        while (lo < hi) {
            long mid = lo + (hi - lo) / 2;
            if (CanSplit(nums, k, mid)) hi = mid;
            else lo = mid + 1;
        }
        return (int) lo;
    }
}
