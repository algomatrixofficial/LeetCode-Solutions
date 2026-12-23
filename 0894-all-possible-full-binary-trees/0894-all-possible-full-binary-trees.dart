/*
Brute Force

class Solution {
  List<TreeNode?> allPossibleFBT(int n) {
    if (n % 2 == 0) return [];
    if (n == 1) return [TreeNode(0)];
    List<TreeNode?> res = [];
    for (int left = 1; left < n; left += 2) {
      for (TreeNode? l in allPossibleFBT(left)) {
        for (TreeNode? r in allPossibleFBT(n - 1 - left)) {
          res.add(TreeNode(0, l, r));
        }
      }
    }
    return res;
  }
}
*/

/*
Better Approach

class Solution {
  Map<int, List<TreeNode?>> memo = {};

  List<TreeNode?> allPossibleFBT(int n) {
    if (n % 2 == 0) return [];
    if (n == 1) return [TreeNode(0)];
    List<TreeNode?>? cached = memo[n];
    if (cached != null) return cached;
    List<TreeNode?> res = [];
    for (int left = 1; left < n; left += 2) {
      for (TreeNode? l in allPossibleFBT(left)) {
        for (TreeNode? r in allPossibleFBT(n - 1 - left)) {
          res.add(TreeNode(0, l, r));
        }
      }
    }
    memo[n] = res;
    return res;
  }
}
*/

class Solution {
  List<TreeNode?> allPossibleFBT(int n) {
    if (n % 2 == 0) return [];
    List<List<TreeNode?>> dp = List.generate(n + 1, (_) => <TreeNode?>[]);
    dp[1] = [TreeNode(0)];
    for (int size = 3; size <= n; size += 2) {
      for (int left = 1; left < size; left += 2) {
        for (TreeNode? l in dp[left]) {
          for (TreeNode? r in dp[size - 1 - left]) {
            dp[size].add(TreeNode(0, l, r));
          }
        }
      }
    }
    return dp[n];
  }
}
