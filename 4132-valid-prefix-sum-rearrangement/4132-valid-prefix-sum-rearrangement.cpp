/*
Brute Force

class Solution {
public:
    vector<int> order;
    vector<bool> used;

    bool build(vector<int>& nums, long long sum, long long k) {
        if (order.size() == nums.size()) return true;
        for (int i = 0; i < nums.size(); i++) {
            if (used[i] || sum + nums[i] == k) continue;
            used[i] = true;
            order.push_back(nums[i]);
            if (build(nums, sum + nums[i], k)) return true;
            order.pop_back();
            used[i] = false;
        }
        return false;
    }

    vector<int> rearrangeArray(vector<int>& nums, long long k) {
        used.assign(nums.size(), false);
        if (build(nums, 0, k)) return order;
        return {};
    }
};
*/

/*
Better Approach

class Solution {
public:
    bool valid(vector<int>& a, long long k) {
        long long sum = 0;
        for (int x : a) {
            sum += x;
            if (sum == k) return false;
        }
        return true;
    }

    vector<int> rearrangeArray(vector<int>& nums, long long k) {
        vector<int> a = nums;
        sort(a.begin(), a.end());
        if (valid(a, k)) return a;
        int n = a.size();
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++) {
                swap(a[i], a[j]);
                if (valid(a, k)) return a;
                swap(a[i], a[j]);
            }
        for (int j = 0; j < n; j++) {
            vector<int> b;
            for (int t = 0; t < n; t++) if (t != j) b.push_back(a[t]);
            b.push_back(a[j]);
            if (valid(b, k)) return b;
        }
        return {};
    }
};
*/

class Solution {
public:
    vector<int> rearrangeArray(vector<int>& nums, long long k) {
        vector<int> a = nums;
        sort(a.begin(), a.end());
        int n = a.size();
        long long sum = 0;
        for (int x : a) sum += x;
        if (sum == k) return {};
        sum = 0;
        for (int i = 0; i < n; i++) {
            sum += a[i];
            if (sum > k) break;
            if (sum < k) continue;
            for (int j = i + 1; j < n; j++)
                if (a[j] != a[i]) {
                    swap(a[i], a[j]);
                    return a;
                }
            for (int j = 0; j < i; j++)
                if (a[j] != a[i]) {
                    int v = a[j];
                    a.erase(a.begin() + j);
                    a.push_back(v);
                    return a;
                }
            return {};
        }
        return a;
    }
};
