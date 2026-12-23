/*
Brute Force

class Solution {
public:
    vector<TreeNode*> allPossibleFBT(int n) {
        if (n % 2 == 0) return {};
        if (n == 1) return {new TreeNode(0)};
        vector<TreeNode*> res;
        for (int left = 1; left < n; left += 2) {
            for (TreeNode* l : allPossibleFBT(left))
                for (TreeNode* r : allPossibleFBT(n - 1 - left))
                    res.push_back(new TreeNode(0, l, r));
        }
        return res;
    }
};
*/

/*
Better Approach

class Solution {
public:
    unordered_map<int, vector<TreeNode*>> memo;

    vector<TreeNode*> allPossibleFBT(int n) {
        if (n % 2 == 0) return {};
        if (n == 1) return {new TreeNode(0)};
        if (memo.count(n)) return memo[n];
        vector<TreeNode*> res;
        for (int left = 1; left < n; left += 2) {
            for (TreeNode* l : allPossibleFBT(left))
                for (TreeNode* r : allPossibleFBT(n - 1 - left))
                    res.push_back(new TreeNode(0, l, r));
        }
        return memo[n] = res;
    }
};
*/

class Solution {
public:
    vector<TreeNode*> allPossibleFBT(int n) {
        if (n % 2 == 0) return {};
        vector<vector<TreeNode*>> dp(n + 1);
        dp[1] = {new TreeNode(0)};
        for (int size = 3; size <= n; size += 2) {
            for (int left = 1; left < size; left += 2) {
                for (TreeNode* l : dp[left])
                    for (TreeNode* r : dp[size - 1 - left])
                        dp[size].push_back(new TreeNode(0, l, r));
            }
        }
        return dp[n];
    }
};
