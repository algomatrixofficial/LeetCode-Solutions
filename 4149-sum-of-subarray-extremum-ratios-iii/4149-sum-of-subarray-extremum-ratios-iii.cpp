/*
Brute Force

class Solution {
public:
    long long extremumRatioSum(vector<int>& nums) {
        int n = nums.size();
        long long total = 0;
        for (int i = 0; i < n; i++) {
            int mx = nums[i], mn = nums[i];
            for (int j = i; j < n; j++) {
                mx = max(mx, nums[j]);
                mn = min(mn, nums[j]);
                total += mn / mx;
            }
        }
        return total;
    }
};
*/

class Solution {
public:
    long long extremumRatioSum(vector<int>& nums) {
        long long total = 0, run = 0;
        for (int i = 0; i < nums.size(); i++) {
            run = (i > 0 && nums[i] == nums[i - 1]) ? run + 1 : 1;
            total += run;
        }
        return total;
    }
};
