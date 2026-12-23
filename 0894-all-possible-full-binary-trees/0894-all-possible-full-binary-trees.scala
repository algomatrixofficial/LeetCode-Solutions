/*
Brute Force

object Solution {
    def allPossibleFBT(n: Int): List[TreeNode] = {
        if (n % 2 == 0) Nil
        else if (n == 1) List(new TreeNode(0))
        else (for {
            left <- (1 until n by 2).toList
            l <- allPossibleFBT(left)
            r <- allPossibleFBT(n - 1 - left)
        } yield new TreeNode(0, l, r))
    }
}
*/

/*
Better Approach

object Solution {
    def allPossibleFBT(n: Int): List[TreeNode] = {
        val memo = scala.collection.mutable.HashMap[Int, List[TreeNode]]()
        def build(k: Int): List[TreeNode] = {
            if (k % 2 == 0) Nil
            else if (k == 1) List(new TreeNode(0))
            else memo.getOrElseUpdate(k, for {
                left <- (1 until k by 2).toList
                l <- build(left)
                r <- build(k - 1 - left)
            } yield new TreeNode(0, l, r))
        }
        build(n)
    }
}
*/

object Solution {
    def allPossibleFBT(n: Int): List[TreeNode] = {
        if (n % 2 == 0) return Nil
        val dp = Array.fill(n + 1)(List.empty[TreeNode])
        dp(1) = List(new TreeNode(0))
        for (size <- 3 to n by 2) {
            dp(size) = for {
                left <- (1 until size by 2).toList
                l <- dp(left)
                r <- dp(size - 1 - left)
            } yield new TreeNode(0, l, r)
        }
        dp(n)
    }
}
