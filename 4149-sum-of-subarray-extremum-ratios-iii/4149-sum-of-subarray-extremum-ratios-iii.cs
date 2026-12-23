/*
Brute Force

public class Solution {
    public long ExtremumRatioSum(int[] nums) {
        int n = nums.Length;
        long total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.Max(mx, nums[j]);
                mn = Math.Min(mn, nums[j]);
                total += mn / mx;
            }
        }
        return total;
    }
}
*/

public class Solution {
    public long ExtremumRatioSum(int[] nums) {
        long total = 0, run = 0;
        for (int i = 0; i < nums.Length; i++) {
            run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1;
            total += run;
        }
        return total;
    }
}
