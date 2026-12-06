/*
Brute Force

class Solution {
public:
    vector<int> simulateArray(vector<int>& nums, int k) {
        vector<int> a = nums;
        int n = a.size();
        for (int step = 0; step < k; step++) {
            vector<int> updated = a;
            for (int i = 0; i < n; i++) {
                if (i > 0 && a[i] > a[i - 1]) updated[i]++;
                if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--;
            }
            a = updated;
        }
        return a;
    }
};
*/

/*
Better Approach

class Solution {
public:
    vector<int> simulateArray(vector<int>& nums, int k) {
        int n = nums.size();
        vector<int> cur = nums, nxt(n);
        while (k--) {
            for (int i = 0; i < n; i++) {
                int d = 0;
                if (i > 0 && cur[i] > cur[i - 1]) d++;
                if (i < n - 1 && cur[i] <= cur[i + 1]) d--;
                nxt[i] = cur[i] + d;
            }
            swap(cur, nxt);
        }
        return cur;
    }
};
*/

class Solution {
public:
    vector<int> simulateArray(vector<int>& nums, int k) {
        int n = nums.size();
        while (k--) {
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
};
