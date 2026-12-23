/*
Brute Force

class Solution {
    public long extremumRatioSum(int[] nums) {
        int n = nums.length;
        long total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = Math.max(mx, nums[j]);
                mn = Math.min(mn, nums[j]);
                total += mn / mx;
            }
        }
        return total;
    }
}
*/

class Solution {
    public long extremumRatioSum(int[] nums) {
        long total = 0, run = 0;
        for (int i = 0; i < nums.length; i++) {
            run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1;
            total += run;
        }
        return total;
    }
}
