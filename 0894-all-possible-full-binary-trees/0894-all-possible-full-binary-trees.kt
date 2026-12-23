/*
Brute Force

class Solution {
    fun allPossibleFBT(n: Int): List<TreeNode?> {
        if (n % 2 == 0) return emptyList()
        if (n == 1) return listOf(TreeNode(0))
        val res = ArrayList<TreeNode?>()
        for (left in 1 until n step 2) {
            for (l in allPossibleFBT(left))
                for (r in allPossibleFBT(n - 1 - left)) {
                    val node = TreeNode(0)
                    node.left = l
                    node.right = r
                    res.add(node)
                }
        }
        return res
    }
}
*/

/*
Better Approach

class Solution {
    val memo = HashMap<Int, List<TreeNode?>>()

    fun allPossibleFBT(n: Int): List<TreeNode?> {
        if (n % 2 == 0) return emptyList()
        if (n == 1) return listOf(TreeNode(0))
        memo[n]?.let { return it }
        val res = ArrayList<TreeNode?>()
        for (left in 1 until n step 2) {
            for (l in allPossibleFBT(left))
                for (r in allPossibleFBT(n - 1 - left)) {
                    val node = TreeNode(0)
                    node.left = l
                    node.right = r
                    res.add(node)
                }
        }
        memo[n] = res
        return res
    }
}
*/

class Solution {
    fun allPossibleFBT(n: Int): List<TreeNode?> {
        if (n % 2 == 0) return emptyList()
        val dp = Array(n + 1) { ArrayList<TreeNode?>() }
        dp[1].add(TreeNode(0))
        for (size in 3..n step 2) {
            for (left in 1 until size step 2) {
                for (l in dp[left])
                    for (r in dp[size - 1 - left]) {
                        val node = TreeNode(0)
                        node.left = l
                        node.right = r
                        dp[size].add(node)
                    }
            }
        }
        return dp[n]
    }
}
