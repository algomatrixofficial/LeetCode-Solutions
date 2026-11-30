/*
Brute Force

class Solution {
    public List<Integer> diffWaysToCompute(String expression) {
        List<Integer> res = new ArrayList<>();
        for (int i = 0; i < expression.length(); i++) {
            char c = expression.charAt(i);
            if (c == '+' || c == '-' || c == '*') {
                List<Integer> left = diffWaysToCompute(expression.substring(0, i));
                List<Integer> right = diffWaysToCompute(expression.substring(i + 1));
                for (int a : left)
                    for (int b : right)
                        res.add(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.isEmpty()) res.add(Integer.parseInt(expression));
        return res;
    }
}
*/

/*
Better Approach

class Solution {
    Map<String, List<Integer>> memo = new HashMap<>();

    public List<Integer> diffWaysToCompute(String expression) {
        if (memo.containsKey(expression)) return memo.get(expression);
        List<Integer> res = new ArrayList<>();
        for (int i = 0; i < expression.length(); i++) {
            char c = expression.charAt(i);
            if (c == '+' || c == '-' || c == '*') {
                List<Integer> left = diffWaysToCompute(expression.substring(0, i));
                List<Integer> right = diffWaysToCompute(expression.substring(i + 1));
                for (int a : left)
                    for (int b : right)
                        res.add(c == '+' ? a + b : c == '-' ? a - b : a * b);
            }
        }
        if (res.isEmpty()) res.add(Integer.parseInt(expression));
        memo.put(expression, res);
        return res;
    }
}
*/

class Solution {
    public List<Integer> diffWaysToCompute(String expression) {
        List<Integer> nums = new ArrayList<>();
        List<Character> ops = new ArrayList<>();
        int num = 0;
        for (char c : expression.toCharArray()) {
            if (Character.isDigit(c)) {
                num = num * 10 + (c - '0');
            } else {
                nums.add(num);
                ops.add(c);
                num = 0;
            }
        }
        nums.add(num);
        int n = nums.size();
        List<Integer>[][] dp = new ArrayList[n][n];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) dp[i][j] = new ArrayList<>();
            dp[i][i].add(nums.get(i));
        }
        for (int len = 2; len <= n; len++) {
            for (int i = 0; i + len - 1 < n; i++) {
                int j = i + len - 1;
                for (int k = i; k < j; k++) {
                    char op = ops.get(k);
                    for (int a : dp[i][k])
                        for (int b : dp[k + 1][j])
                            dp[i][j].add(op == '+' ? a + b : op == '-' ? a - b : a * b);
                }
            }
        }
        return dp[0][n - 1];
    }
}
