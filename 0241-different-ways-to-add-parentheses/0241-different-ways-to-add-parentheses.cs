/*
Brute Force

public class Solution {
    public IList<int> DiffWaysToCompute(string expression) {
        var res = new List<int>();
        for (int i = 0; i < expression.Length; i++) {
            char c = expression[i];
            if (c == '+' || c == '-' || c == '*') {
                var left = DiffWaysToCompute(expression.Substring(0, i));
                var right = DiffWaysToCompute(expression.Substring(i + 1));
                foreach (int a in left)
                    foreach (int b in right)
                        res.Add(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.Count == 0) res.Add(int.Parse(expression));
        return res;
    }
}
*/

/*
Better Approach

public class Solution {
    Dictionary<string, IList<int>> memo = new Dictionary<string, IList<int>>();

    public IList<int> DiffWaysToCompute(string expression) {
        if (memo.ContainsKey(expression)) return memo[expression];
        var res = new List<int>();
        for (int i = 0; i < expression.Length; i++) {
            char c = expression[i];
            if (c == '+' || c == '-' || c == '*') {
                var left = DiffWaysToCompute(expression.Substring(0, i));
                var right = DiffWaysToCompute(expression.Substring(i + 1));
                foreach (int a in left)
                    foreach (int b in right)
                        res.Add(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.Count == 0) res.Add(int.Parse(expression));
        memo[expression] = res;
        return res;
    }
}
*/

public class Solution {
    public IList<int> DiffWaysToCompute(string expression) {
        var nums = new List<int>();
        var ops = new List<char>();
        int num = 0;
        foreach (char c in expression) {
            if (char.IsDigit(c)) {
                num = num * 10 + (c - '0');
            } else {
                nums.Add(num);
                ops.Add(c);
                num = 0;
            }
        }
        nums.Add(num);
        int n = nums.Count;
        var dp = new List<int>[n, n];
        for (int i = 0; i < n; i++)
            for (int j = 0; j < n; j++)
                dp[i, j] = new List<int>();
        for (int i = 0; i < n; i++) dp[i, i].Add(nums[i]);
        for (int len = 2; len <= n; len++) {
            for (int i = 0; i + len - 1 < n; i++) {
                int j = i + len - 1;
                for (int k = i; k < j; k++) {
                    char op = ops[k];
                    foreach (int a in dp[i, k])
                        foreach (int b in dp[k + 1, j])
                            dp[i, j].Add(op == '+' ? a + b : op == '-' ? a - b : a * b);
                }
            }
        }
        return dp[0, n - 1];
    }
}
