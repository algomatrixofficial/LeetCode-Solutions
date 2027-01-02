class Solution {
public:
    // Brute Force
    // int longestValid(vector<int>& nums) {
    //     int n = nums.size(), best = 0;
    //     for (int i = 0; i < n; i++)
    //         for (int j = i; j < n; j++) {
    //             long long sum = 0;
    //             for (int k = i; k <= j; k++) sum += nums[k];
    //             int len = j - i + 1;
    //             if (sum % len == 0 &&
    //                 find(nums.begin() + i, nums.begin() + j + 1, sum / len) == nums.begin() + j + 1)
    //                 best = max(best, len);
    //         }
    //     return best;
    // }

    // Better
    // int longestValid(vector<int>& nums) {
    //     int n = nums.size(), best = 0;
    //     for (int i = 0; i < n; i++) {
    //         long long sum = 0;
    //         for (int j = i; j < n; j++) {
    //             sum += nums[j];
    //             int len = j - i + 1;
    //             if (sum % len == 0 &&
    //                 find(nums.begin() + i, nums.begin() + j + 1, sum / len) == nums.begin() + j + 1)
    //                 best = max(best, len);
    //         }
    //     }
    //     return best;
    // }

    // Optimized
    int longestValidSubarray(vector<int>& nums) {
        int n = nums.size(), best = 0;
        for (int i = 0; i < n && n - i > best; i++) {
            long long sum = 0;
            unordered_set<int> seen;
            for (int j = i; j < n; j++) {
                sum += nums[j];
                seen.insert(nums[j]);
                int len = j - i + 1;
                if (sum % len == 0 && !seen.count(sum / len))
                    best = max(best, len);
            }
        }
        return best;
    }
};