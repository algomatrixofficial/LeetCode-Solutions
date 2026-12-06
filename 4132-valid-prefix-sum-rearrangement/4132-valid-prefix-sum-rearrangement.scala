/*
Brute Force

object Solution {
    def rearrangeArray(nums: Array[Int], k: Long): Array[Int] = {
        val n = nums.length
        val used = Array.fill(n)(false)
        val order = new Array[Int](n)
        def build(pos: Int, sum: Long): Boolean = {
            if (pos == n) return true
            for (i <- 0 until n) {
                if (!used(i) && sum + nums(i) != k) {
                    used(i) = true
                    order(pos) = nums(i)
                    if (build(pos + 1, sum + nums(i))) return true
                    used(i) = false
                }
            }
            false
        }
        if (build(0, 0L)) order else Array.empty[Int]
    }
}
*/

/*
Better Approach

object Solution {
    def valid(a: Array[Int], k: Long): Boolean = {
        var sum = 0L
        for (x <- a) {
            sum += x
            if (sum == k) return false
        }
        true
    }

    def rearrangeArray(nums: Array[Int], k: Long): Array[Int] = {
        val a = nums.sorted
        if (valid(a, k)) return a
        val n = a.length
        for (i <- 0 until n; j <- i + 1 until n) {
            val t = a(i); a(i) = a(j); a(j) = t
            if (valid(a, k)) return a
            a(j) = a(i); a(i) = t
        }
        for (j <- 0 until n) {
            val b = (a.take(j) ++ a.drop(j + 1)) :+ a(j)
            if (valid(b, k)) return b
        }
        Array.empty[Int]
    }
}
*/

object Solution {
    def rearrangeArray(nums: Array[Int], k: Long): Array[Int] = {
        val a = nums.sorted
        val n = a.length
        if (a.map(_.toLong).sum == k) return Array.empty[Int]
        var sum = 0L
        var i = 0
        while (i < n) {
            sum += a(i)
            if (sum > k) return a
            if (sum == k) {
                var j = i + 1
                while (j < n) {
                    if (a(j) != a(i)) {
                        val t = a(i); a(i) = a(j); a(j) = t
                        return a
                    }
                    j += 1
                }
                j = 0
                while (j < i) {
                    if (a(j) != a(i)) return (a.take(j) ++ a.drop(j + 1)) :+ a(j)
                    j += 1
                }
                return Array.empty[Int]
            }
            i += 1
        }
        a
    }
}
