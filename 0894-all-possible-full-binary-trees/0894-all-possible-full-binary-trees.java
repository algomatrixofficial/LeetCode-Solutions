/*
Brute Force

class Solution {
    public List<TreeNode> allPossibleFBT(int n) {
        List<TreeNode> res = new ArrayList<>();
        if (n % 2 == 0) return res;
        if (n == 1) {
            res.add(new TreeNode(0));
            return res;
        }
        for (int left = 1; left < n; left += 2) {
            for (TreeNode l : allPossibleFBT(left))
                for (TreeNode r : allPossibleFBT(n - 1 - left))
                    res.add(new TreeNode(0, l, r));
        }
        return res;
    }
}
*/

/*
Better Approach

class Solution {
    Map<Integer, List<TreeNode>> memo = new HashMap<>();

    public List<TreeNode> allPossibleFBT(int n) {
        if (memo.containsKey(n)) return memo.get(n);
        List<TreeNode> res = new ArrayList<>();
        if (n % 2 == 1) {
            if (n == 1) res.add(new TreeNode(0));
            for (int left = 1; left < n; left += 2) {
                for (TreeNode l : allPossibleFBT(left))
                    for (TreeNode r : allPossibleFBT(n - 1 - left))
                        res.add(new TreeNode(0, l, r));
            }
        }
        memo.put(n, res);
        return res;
    }
}
*/

class Solution {
    public List<TreeNode> allPossibleFBT(int n) {
        if (n % 2 == 0) return new ArrayList<>();
        List<List<TreeNode>> dp = new ArrayList<>();
        for (int i = 0; i <= n; i++) dp.add(new ArrayList<>());
        dp.get(1).add(new TreeNode(0));
        for (int size = 3; size <= n; size += 2) {
            for (int left = 1; left < size; left += 2) {
                for (TreeNode l : dp.get(left))
                    for (TreeNode r : dp.get(size - 1 - left))
                        dp.get(size).add(new TreeNode(0, l, r));
            }
        }
        return dp.get(n);
    }
}
