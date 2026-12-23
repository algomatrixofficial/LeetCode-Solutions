/*
Brute Force

public class Solution {
    public double ExtremumRatioSum(int[] nums) {
        int n = nums.Length;
        double total = 0;
        for (int i = 0; i < n; i++)
            for (int j = i; j < n; j++) {
                int mx = nums[i], mn = nums[i];
                for (int k = i; k <= j; k++) {
                    mx = Math.Max(mx, nums[k]);
                    mn = Math.Min(mn, nums[k]);
                }
                total += (double)mx / mn;
            }
        return total;
    }
}
*/

public class Solution {
    public double ExtremumRatioSum(int[] nums) {
        int n = nums.Length;
        double total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.Max(mx, nums[j]);
                mn = Math.Min(mn, nums[j]);
                total += (double)mx / mn;
            }
        }
        return total;
    }
}
