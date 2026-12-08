/*
Brute Force

object Solution {
    def trap(height: Array[Int]): Int = {
        val n = height.length
        var total = 0
        for (i <- 0 until n) {
            val leftMax = height.slice(0, i + 1).max
            val rightMax = height.slice(i, n).max
            total += math.min(leftMax, rightMax) - height(i)
        }
        total
    }
}
*/

/*
Better Approach

object Solution {
    def trap(height: Array[Int]): Int = {
        val n = height.length
        val prefixMax = new Array[Int](n)
        val suffixMax = new Array[Int](n)
        prefixMax(0) = height(0)
        for (i <- 1 until n) prefixMax(i) = math.max(prefixMax(i - 1), height(i))
        suffixMax(n - 1) = height(n - 1)
        for (i <- n - 2 to 0 by -1) suffixMax(i) = math.max(suffixMax(i + 1), height(i))
        (0 until n).map(i => math.min(prefixMax(i), suffixMax(i)) - height(i)).sum
    }
}
*/

object Solution {
    def trap(height: Array[Int]): Int = {
        var left = 0
        var right = height.length - 1
        var leftMax = 0
        var rightMax = 0
        var total = 0
        while (left < right) {
            if (height(left) <= height(right)) {
                if (leftMax > height(left)) total += leftMax - height(left)
                else leftMax = height(left)
                left += 1
            } else {
                if (rightMax > height(right)) total += rightMax - height(right)
                else rightMax = height(right)
                right -= 1
            }
        }
        total
    }
}