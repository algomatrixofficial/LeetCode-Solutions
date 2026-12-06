/*
Brute Force

public class Solution {
    public int LongestMirrorSubsequence(int[] nums) {
        int n = nums.Length, best = 0;
        for (long mask = 1; mask < (1L << n); mask++) {
            var seq = new List<int>();
            for (int i = 0; i < n; i++) if ((mask >> i & 1) == 1) seq.Add(nums[i]);
            int m = seq.Count, half = m / 2, left = 0, right = 0;
            for (int i = 0; i < half; i++) {
                left += seq[i];
                right += seq[m - 1 - i];
            }
            if (left == right) best = Math.Max(best, m);
        }
        return best;
    }
}
*/

/*
Better Approach

public class Solution {
    bool[,] Reach(int[] nums, int from, int to) {
        var dp = new bool[26, 1001];
        dp[0, 500] = true;
        for (int i = from; i < to; i++) {
            int x = nums[i];
            for (int k = 25; k >= 1; k--)
                for (int s = 0; s <= 1000; s++)
                    if (dp[k - 1, s] && s + x >= 0 && s + x <= 1000) dp[k, s + x] = true;
        }
        return dp;
    }

    public int LongestMirrorSubsequence(int[] nums) {
        int n = nums.Length, best = 1;
        for (int b = 0; b <= n; b++) {
            var left = Reach(nums, 0, b);
            var right = Reach(nums, b, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k, s] && right[k, s]) best = Math.Max(best, 2 * k);
        }
        for (int p = 0; p < n; p++) {
            var left = Reach(nums, 0, p);
            var right = Reach(nums, p + 1, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k, s] && right[k, s]) best = Math.Max(best, 2 * k + 1);
        }
        return best;
    }
}
*/

public class Solution {
    public int LongestMirrorSubsequence(int[] nums) {
        int n = nums.Length;
        var pre = new bool[n + 1, 26, 1001];
        var suf = new bool[n + 1, 26, 1001];
        pre[0, 0, 500] = true;
        suf[n, 0, 500] = true;
        for (int i = 0; i < n; i++) {
            int x = nums[i];
            for (int k = 0; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    pre[i + 1, k, s] = pre[i, k, s] || (k > 0 && s - x >= 0 && s - x <= 1000 && pre[i, k - 1, s - x]);
        }
        for (int i = n - 1; i >= 0; i--) {
            int x = nums[i];
            for (int k = 0; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    suf[i, k, s] = suf[i + 1, k, s] || (k > 0 && s - x >= 0 && s - x <= 1000 && suf[i + 1, k - 1, s - x]);
        }
        int best = 1;
        for (int b = 0; b <= n; b++)
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (pre[b, k, s] && suf[b, k, s]) best = Math.Max(best, 2 * k);
        for (int p = 0; p < n; p++)
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (pre[p, k, s] && suf[p + 1, k, s]) best = Math.Max(best, 2 * k + 1);
        return best;
    }
}
