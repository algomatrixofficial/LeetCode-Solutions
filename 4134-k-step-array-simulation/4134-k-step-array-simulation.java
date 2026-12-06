/*
Brute Force

class Solution {
    public int[] simulateArray(int[] nums, int k) {
        int[] a = nums.clone();
        int n = a.length;
        for (int step = 0; step < k; step++) {
            int[] updated = a.clone();
            for (int i = 0; i < n; i++) {
                if (i > 0 && a[i] > a[i - 1]) updated[i]++;
                if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--;
            }
            a = updated;
        }
        return a;
    }
}
*/

/*
Better Approach

class Solution {
    public int[] simulateArray(int[] nums, int k) {
        int n = nums.length;
        int[] cur = nums.clone(), nxt = new int[n];
        while (k-- > 0) {
            for (int i = 0; i < n; i++) {
                int d = 0;
                if (i > 0 && cur[i] > cur[i - 1]) d++;
                if (i < n - 1 && cur[i] <= cur[i + 1]) d--;
                nxt[i] = cur[i] + d;
            }
            int[] t = cur; cur = nxt; nxt = t;
        }
        return cur;
    }
}
*/

class Solution {
    public int[] simulateArray(int[] nums, int k) {
        int n = nums.length;
        while (k-- > 0) {
            int prev = nums[0];
            for (int i = 0; i < n; i++) {
                int cur = nums[i], d = 0;
                if (i > 0 && cur > prev) d++;
                if (i < n - 1 && cur <= nums[i + 1]) d--;
                prev = cur;
                nums[i] = cur + d;
            }
        }
        return nums;
    }
}
