/*
Brute Force

object Solution {
    def findPermutationDifference(s: String, t: String): Long = {
        val n = s.length
        val used = new Array[Boolean](n)
        var total = 0L
        for (i <- 0 until n) {
            var j = 0
            var found = false
            while (!found && j < n) {
                if (!used(j) && t(j) == s(i)) {
                    used(j) = true
                    total += math.abs(i - j)
                    found = true
                }
                j += 1
            }
        }
        total
    }
}
*/

object Solution {
    def findPermutationDifference(s: String, t: String): Long = {
        val n = s.length
        val cnt = new Array[Int](27)
        for (j <- 0 until n) cnt(t(j) - 'a' + 1) += 1
        for (c <- 0 until 26) cnt(c + 1) += cnt(c)
        val pos = new Array[Int](n)
        val fill = cnt.clone()
        for (j <- 0 until n) {
            val c = t(j) - 'a'
            pos(fill(c)) = j
            fill(c) += 1
        }
        val ptr = cnt.clone()
        var total = 0L
        for (i <- 0 until n) {
            val c = s(i) - 'a'
            total += math.abs(i - pos(ptr(c)))
            ptr(c) += 1
        }
        total
    }
}
