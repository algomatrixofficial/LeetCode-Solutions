/*
Brute Force

class Solution {
public:
    vector<int> diffWaysToCompute(string expression) {
        vector<int> res;
        for (int i = 0; i < expression.size(); i++) {
            char c = expression[i];
            if (c == '+' || c == '-' || c == '*') {
                vector<int> left = diffWaysToCompute(expression.substr(0, i));
                vector<int> right = diffWaysToCompute(expression.substr(i + 1));
                for (int a : left)
                    for (int b : right)
                        res.push_back(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.empty()) res.push_back(stoi(expression));
        return res;
    }
};
*/

/*
Better Approach

class Solution {
public:
    unordered_map<string, vector<int>> memo;

    vector<int> diffWaysToCompute(string expression) {
        if (memo.count(expression)) return memo[expression];
        vector<int> res;
        for (int i = 0; i < expression.size(); i++) {
            char c = expression[i];
            if (c == '+' || c == '-' || c == '*') {
                vector<int> left = diffWaysToCompute(expression.substr(0, i));
                vector<int> right = diffWaysToCompute(expression.substr(i + 1));
                for (int a : left)
                    for (int b : right)
                        res.push_back(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.empty()) res.push_back(stoi(expression));
        return memo[expression] = res;
    }
};
*/

class Solution {
public:
    vector<int> diffWaysToCompute(string expression) {
        vector<int> nums;
        vector<char> ops;
        int num = 0;
        for (char c : expression) {
            if (isdigit(c)) {
                num = num * 10 + (c - '0');
            } else {
                nums.push_back(num);
                ops.push_back(c);
                num = 0;
            }
        }
        nums.push_back(num);
        int n = nums.size();
        vector<vector<vector<int>>> dp(n, vector<vector<int>>(n));
        for (int i = 0; i < n; i++) dp[i][i] = {nums[i]};
        for (int len = 2; len <= n; len++) {
            for (int i = 0; i + len - 1 < n; i++) {
                int j = i + len - 1;
                for (int k = i; k < j; k++) {
                    for (int a : dp[i][k]) {
                        for (int b : dp[k + 1][j]) {
                            char op = ops[k];
                            dp[i][j].push_back(op == '+' ? a + b : op == '-' ? a - b : a * b);
                        }
                    }
                }
            }
        }
        return dp[0][n - 1];
    }
};
