/*
Brute Force

class Solution {
public:
    vector<long long> countSubarrays(vector<int>& nums, vector<vector<int>>& queries) {
        vector<long long> ans;
        for (auto& q : queries) {
            long long count = 0;
            for (int i = q[0]; i <= q[1]; i++) {
                int a = nums[i], g = nums[i];
                for (int j = i; j <= q[1]; j++) {
                    a &= nums[j];
                    g = gcd(g, nums[j]);
                    if (a == g) count++;
                }
            }
            ans.push_back(count);
        }
        return ans;
    }
};
*/

class Solution {
    int n;
    vector<long long> b1, b2;

    void add(vector<long long>& b, int i, long long v) {
        for (i++; i <= n + 1; i += i & -i) b[i] += v;
    }

    long long pre(vector<long long>& b, int i) {
        long long s = 0;
        for (i++; i > 0; i -= i & -i) s += b[i];
        return s;
    }

    void rangeAdd(int l, int r) {
        add(b1, l, 1);
        add(b1, r + 1, -1);
        add(b2, l, l);
        add(b2, r + 1, -(long long)(r + 1));
    }

    long long prefixSum(int i) {
        if (i < 0) return 0;
        return pre(b1, i) * (i + 1) - pre(b2, i);
    }

public:
    vector<long long> countSubarrays(vector<int>& nums, vector<vector<int>>& queries) {
        n = nums.size();
        b1.assign(n + 2, 0);
        b2.assign(n + 2, 0);
        vector<vector<int>> byRight(n);
        for (int k = 0; k < (int)queries.size(); k++) byRight[queries[k][1]].push_back(k);
        vector<long long> ans(queries.size());
        vector<array<int, 4>> groups, next;
        for (int j = 0; j < n; j++) {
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
                if (a == g) rangeAdd(lo, hi);
            for (int k : byRight[j]) ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1);
        }
        return ans;
    }
};
