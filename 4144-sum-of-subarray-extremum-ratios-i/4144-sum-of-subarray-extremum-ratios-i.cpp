/*
Brute Force

class Solution {
public:
    double extremumRatioSum(vector<int>& nums) {
        int n = nums.size();
        double total = 0;
        for (int i = 0; i < n; i++)
            for (int j = i; j < n; j++) {
                int mx = nums[i], mn = nums[i];
                for (int k = i; k <= j; k++) {
                    mx = max(mx, nums[k]);
                    mn = min(mn, nums[k]);
                }
                total += (double)mx / mn;
            }
        return total;
    }
};
*/

class Solution {
public:
    double extremumRatioSum(vector<int>& nums) {
        int n = nums.size();
        double total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = max(mx, nums[j]);
                mn = min(mn, nums[j]);
                total += (double)mx / mn;
            }
        }
        return total;
    }
};
