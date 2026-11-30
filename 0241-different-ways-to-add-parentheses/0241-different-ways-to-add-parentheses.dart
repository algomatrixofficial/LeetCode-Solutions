/*
Brute Force

class Solution {
  List<int> diffWaysToCompute(String expression) {
    List<int> res = [];
    for (int i = 0; i < expression.length; i++) {
      String c = expression[i];
      if (c == '+' || c == '-' || c == '*') {
        for (int a in diffWaysToCompute(expression.substring(0, i))) {
          for (int b in diffWaysToCompute(expression.substring(i + 1))) {
            res.add(c == '+' ? a + b : c == '-' ? a - b : a * b);
          }
        }
      }
    }
    if (res.isEmpty) res.add(int.parse(expression));
    return res;
  }
}
*/

/*
Better Approach

class Solution {
  Map<String, List<int>> memo = {};

  List<int> diffWaysToCompute(String expression) {
    if (memo.containsKey(expression)) return memo[expression]!;
    List<int> res = [];
    for (int i = 0; i < expression.length; i++) {
      String c = expression[i];
      if (c == '+' || c == '-' || c == '*') {
        for (int a in diffWaysToCompute(expression.substring(0, i))) {
          for (int b in diffWaysToCompute(expression.substring(i + 1))) {
            res.add(c == '+' ? a + b : c == '-' ? a - b : a * b);
          }
        }
      }
    }
    if (res.isEmpty) res.add(int.parse(expression));
    memo[expression] = res;
    return res;
  }
}
*/

class Solution {
  List<int> diffWaysToCompute(String expression) {
    List<int> nums = [];
    List<String> ops = [];
    int num = 0;
    for (int i = 0; i < expression.length; i++) {
      int code = expression.codeUnitAt(i);
      if (code >= 48 && code <= 57) {
        num = num * 10 + code - 48;
      } else {
        nums.add(num);
        ops.add(expression[i]);
        num = 0;
      }
    }
    nums.add(num);
    int n = nums.length;
    List<List<List<int>>> dp = List.generate(n, (_) => List.generate(n, (_) => <int>[]));
    for (int i = 0; i < n; i++) dp[i][i].add(nums[i]);
    for (int len = 2; len <= n; len++) {
      for (int i = 0; i + len - 1 < n; i++) {
        int j = i + len - 1;
        for (int k = i; k < j; k++) {
          String op = ops[k];
          for (int a in dp[i][k]) {
            for (int b in dp[k + 1][j]) {
              dp[i][j].add(op == '+' ? a + b : op == '-' ? a - b : a * b);
            }
          }
        }
      }
    }
    return dp[0][n - 1];
  }
}
