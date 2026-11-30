/*
Brute Force

class Solution {
    fun diffWaysToCompute(expression: String): List<Int> {
        val res = mutableListOf<Int>()
        for (i in expression.indices) {
            val c = expression[i]
            if (c == '+' || c == '-' || c == '*') {
                for (a in diffWaysToCompute(expression.substring(0, i)))
                    for (b in diffWaysToCompute(expression.substring(i + 1)))
                        res.add(if (c == '+') a + b else if (c == '-') a - b else a * b)
            }
        }
        if (res.isEmpty()) res.add(expression.toInt())
        return res
    }
}
*/

/*
Better Approach

class Solution {
    val memo = HashMap<String, List<Int>>()

    fun diffWaysToCompute(expression: String): List<Int> {
        memo[expression]?.let { return it }
        val res = mutableListOf<Int>()
        for (i in expression.indices) {
            val c = expression[i]
            if (c == '+' || c == '-' || c == '*') {
                for (a in diffWaysToCompute(expression.substring(0, i)))
                    for (b in diffWaysToCompute(expression.substring(i + 1)))
                        res.add(if (c == '+') a + b else if (c == '-') a - b else a * b)
            }
        }
        if (res.isEmpty()) res.add(expression.toInt())
        memo[expression] = res
        return res
    }
}
*/

class Solution {
    fun diffWaysToCompute(expression: String): List<Int> {
        val nums = mutableListOf<Int>()
        val ops = mutableListOf<Char>()
        var num = 0
        for (c in expression) {
            if (c.isDigit()) {
                num = num * 10 + (c - '0')
            } else {
                nums.add(num)
                ops.add(c)
                num = 0
            }
        }
        nums.add(num)
        val n = nums.size
        val dp = Array(n) { Array(n) { mutableListOf<Int>() } }
        for (i in 0 until n) dp[i][i].add(nums[i])
        for (len in 2..n) {
            for (i in 0..n - len) {
                val j = i + len - 1
                for (k in i until j) {
                    val op = ops[k]
                    for (a in dp[i][k])
                        for (b in dp[k + 1][j])
                            dp[i][j].add(if (op == '+') a + b else if (op == '-') a - b else a * b)
                }
            }
        }
        return dp[0][n - 1]
    }
}
