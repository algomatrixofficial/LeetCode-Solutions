/*
Brute Force

object Solution {
    def getPermutation(n: Int, k: Int): String = {
        (1 to n).permutations.drop(k - 1).next().mkString
    }
}
*/

/*
Better Approach

object Solution {
    def getPermutation(n: Int, k: Int): String = {
        var count = 0
        val used = Array.fill(n + 1)(false)
        val cur = new StringBuilder
        def dfs(): Boolean = {
            if (cur.length == n) {
                count += 1
                return count == k
            }
            for (d <- 1 to n) {
                if (!used(d)) {
                    used(d) = true
                    cur.append(d)
                    if (dfs()) return true
                    cur.deleteCharAt(cur.length - 1)
                    used(d) = false
                }
            }
            false
        }
        dfs()
        cur.toString
    }
}
*/

object Solution {
    def getPermutation(n: Int, k: Int): String = {
        val fact = Array.fill(n + 1)(1)
        for (i <- 1 to n) fact(i) = fact(i - 1) * i
        val digits = scala.collection.mutable.ArrayBuffer((1 to n): _*)
        var r = k - 1
        val sb = new StringBuilder
        for (i <- n to 1 by -1) {
            val idx = r / fact(i - 1)
            r %= fact(i - 1)
            sb.append(digits.remove(idx))
        }
        sb.toString
    }
}
