/*
Brute Force

class Solution {
public:
    int minOperations(vector<int>& nums) {
        vector<int> a = nums;
        int n = a.size(), ops = 0;
        while (true) {
            int i = 0;
            while (i < n / 2 && a[i] == a[n - 1 - i]) i++;
            if (i == n / 2) return ops;
            int x = a[i], y = a[n - 1 - i];
            for (int& v : a) if (v == x) v = y;
            ops++;
        }
    }
};
*/

/*
Better Approach

class Solution {
public:
    int minOperations(vector<int>& nums) {
        int n = nums.size();
        unordered_map<int, vector<int>> adj;
        for (int i = 0; i < n / 2; i++) {
            int x = nums[i], y = nums[n - 1 - i];
            if (x == y) continue;
            adj[x].push_back(y);
            adj[y].push_back(x);
        }
        unordered_set<int> seen;
        int ops = 0;
        for (auto& [start, _] : adj) {
            if (seen.count(start)) continue;
            int size = 0;
            vector<int> stack = {start};
            seen.insert(start);
            while (!stack.empty()) {
                int v = stack.back();
                stack.pop_back();
                size++;
                for (int w : adj[v])
                    if (!seen.count(w)) {
                        seen.insert(w);
                        stack.push_back(w);
                    }
            }
            ops += size - 1;
        }
        return ops;
    }
};
*/

class Solution {
public:
    unordered_map<int, int> parent;

    int find(int x) {
        if (!parent.count(x)) parent[x] = x;
        while (parent[x] != x) {
            parent[x] = parent[parent[x]];
            x = parent[x];
        }
        return x;
    }

    int minOperations(vector<int>& nums) {
        int n = nums.size(), ops = 0;
        for (int i = 0; i < n / 2; i++) {
            int a = find(nums[i]), b = find(nums[n - 1 - i]);
            if (a != b) {
                parent[a] = b;
                ops++;
            }
        }
        return ops;
    }
};
