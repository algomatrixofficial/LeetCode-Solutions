/*
Brute Force

class Solution {
public:
    long long countSubarrays(vector<int>& nums) {
        int n = nums.size();
        long long count = 0;
        for (int i = 0; i < n; i++) {
            int a = nums[i], g = nums[i];
            for (int j = i; j < n; j++) {
                a &= nums[j];
                g = gcd(g, nums[j]);
                if (a == g) count++;
            }
        }
        return count;
    }
};
*/

class Solution {
public:
    long long countSubarrays(vector<int>& nums) {
        vector<array<int, 4>> groups, next;
        long long count = 0;
        for (int j = 0; j < (int)nums.size(); j++) {
            int x = nums[j];
            next.clear();
            for (auto& [a, g, lo, hi] : groups) {
                int na = a & x, ng = gcd(g, x);
                if (!next.empty() && next.back()[0] == na && next.back()[1] == ng) next.back()[3] = hi;
                else next.push_back({na, ng, lo, hi});
            }
            if (!next.empty() && next.back()[0] == x && next.back()[1] == x) next.back()[3] = j;
            else next.push_back({x, x, j, j});
            swap(groups, next);
            for (auto& [a, g, lo, hi] : groups)
                if (a == g) count += hi - lo + 1;
        }
        return count;
    }
};
