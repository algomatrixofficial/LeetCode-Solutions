/*
Brute Force

class Solution {
    public int longestMirrorSubsequence(int[] nums) {
        int n = nums.length, best = 0;
        for (long mask = 1; mask < (1L << n); mask++) {
            List<Integer> seq = new ArrayList<>();
            for (int i = 0; i < n; i++) if ((mask >> i & 1) == 1) seq.add(nums[i]);
            int m = seq.size(), half = m / 2, left = 0, right = 0;
            for (int i = 0; i < half; i++) {
                left += seq.get(i);
                right += seq.get(m - 1 - i);
            }
            if (left == right) best = Math.max(best, m);
        }
        return best;
    }
}
*/

/*
Better Approach

class Solution {
    boolean[][] reach(int[] nums, int from, int to) {
        boolean[][] dp = new boolean[26][1001];
        dp[0][500] = true;
        for (int i = from; i < to; i++) {
            int x = nums[i];
            for (int k = 25; k >= 1; k--)
                for (int s = 0; s <= 1000; s++)
                    if (dp[k - 1][s] && s + x >= 0 && s + x <= 1000) dp[k][s + x] = true;
        }
        return dp;
    }

    public int longestMirrorSubsequence(int[] nums) {
        int n = nums.length, best = 1;
        for (int b = 0; b <= n; b++) {
            boolean[][] left = reach(nums, 0, b), right = reach(nums, b, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k][s] && right[k][s]) best = Math.max(best, 2 * k);
        }
        for (int p = 0; p < n; p++) {
            boolean[][] left = reach(nums, 0, p), right = reach(nums, p + 1, n);
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (left[k][s] && right[k][s]) best = Math.max(best, 2 * k + 1);
        }
        return best;
    }
}
*/

class Solution {
    public int longestMirrorSubsequence(int[] nums) {
        int n = nums.length;
        boolean[][][] pre = new boolean[n + 1][26][1001], suf = new boolean[n + 1][26][1001];
        pre[0][0][500] = true;
        suf[n][0][500] = true;
        for (int i = 0; i < n; i++) {
            int x = nums[i];
            for (int k = 0; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    pre[i + 1][k][s] = pre[i][k][s] || (k > 0 && s - x >= 0 && s - x <= 1000 && pre[i][k - 1][s - x]);
        }
        for (int i = n - 1; i >= 0; i--) {
            int x = nums[i];
            for (int k = 0; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    suf[i][k][s] = suf[i + 1][k][s] || (k > 0 && s - x >= 0 && s - x <= 1000 && suf[i + 1][k - 1][s - x]);
        }
        int best = 1;
        for (int b = 0; b <= n; b++)
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (pre[b][k][s] && suf[b][k][s]) best = Math.max(best, 2 * k);
        for (int p = 0; p < n; p++)
            for (int k = 1; k < 26; k++)
                for (int s = 0; s <= 1000; s++)
                    if (pre[p][k][s] && suf[p + 1][k][s]) best = Math.max(best, 2 * k + 1);
        return best;
    }
}
