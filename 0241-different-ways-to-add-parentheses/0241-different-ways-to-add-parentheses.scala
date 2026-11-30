/*
Brute Force

object Solution {
    def diffWaysToCompute(expression: String): List[Int] = {
        val res = for {
            i <- expression.indices.toList
            c = expression(i)
            if c == '+' || c == '-' || c == '*'
            a <- diffWaysToCompute(expression.substring(0, i))
            b <- diffWaysToCompute(expression.substring(i + 1))
        } yield if (c == '+') a + b else if (c == '-') a - b else a * b
        if (res.isEmpty) List(expression.toInt) else res
    }
}
*/

/*
Better Approach

object Solution {
    val memo = scala.collection.mutable.HashMap[String, List[Int]]()

    def diffWaysToCompute(expression: String): List[Int] = {
        memo.getOrElseUpdate(expression, {
            val res = for {
                i <- expression.indices.toList
                c = expression(i)
                if c == '+' || c == '-' || c == '*'
                a <- diffWaysToCompute(expression.substring(0, i))
                b <- diffWaysToCompute(expression.substring(i + 1))
            } yield if (c == '+') a + b else if (c == '-') a - b else a * b
            if (res.isEmpty) List(expression.toInt) else res
        })
    }
}
*/

object Solution {
    def diffWaysToCompute(expression: String): List[Int] = {
        val nums = scala.collection.mutable.ArrayBuffer[Int]()
        val ops = scala.collection.mutable.ArrayBuffer[Char]()
        var num = 0
        for (c <- expression) {
            if (c.isDigit) num = num * 10 + (c - '0')
            else {
                nums += num
                ops += c
                num = 0
            }
        }
        nums += num
        val n = nums.length
        val dp = Array.fill(n, n)(scala.collection.mutable.ArrayBuffer[Int]())
        for (i <- 0 until n) dp(i)(i) += nums(i)
        for (len <- 2 to n; i <- 0 to n - len) {
            val j = i + len - 1
            for (k <- i until j) {
                val op = ops(k)
                for (a <- dp(i)(k); b <- dp(k + 1)(j))
                    dp(i)(j) += (if (op == '+') a + b else if (op == '-') a - b else a * b)
            }
        }
        dp(0)(n - 1).toList
    }
}
