/*
Brute Force

class Solution {
    fun gcd(x: Int, y: Int): Int {
        var a = x
        var b = y
        while (b != 0) {
            val t = a % b
            a = b
            b = t
        }
        return a
    }

    fun countSubarrays(nums: IntArray, queries: Array<IntArray>): LongArray {
        val ans = LongArray(queries.size)
        for (k in queries.indices) {
            val (l, r) = queries[k]
            for (i in l..r) {
                var a = nums[i]
                var g = nums[i]
                for (j in i..r) {
                    a = a and nums[j]
                    g = gcd(g, nums[j])
                    if (a == g) ans[k]++
                }
            }
        }
        return ans
    }
}
*/

class Solution {
    var n = 0
    lateinit var b1: LongArray
    lateinit var b2: LongArray

    fun gcd(x: Int, y: Int): Int {
        var a = x
        var b = y
        while (b != 0) {
            val t = a % b
            a = b
            b = t
        }
        return a
    }

    fun add(b: LongArray, idx: Int, v: Long) {
        var i = idx + 1
        while (i <= n + 1) {
            b[i] += v
            i += i and -i
        }
    }

    fun pre(b: LongArray, idx: Int): Long {
        var s = 0L
        var i = idx + 1
        while (i > 0) {
            s += b[i]
            i -= i and -i
        }
        return s
    }

    fun prefixSum(i: Int): Long = if (i < 0) 0L else pre(b1, i) * (i + 1) - pre(b2, i)

    fun countSubarrays(nums: IntArray, queries: Array<IntArray>): LongArray {
        n = nums.size
        b1 = LongArray(n + 2)
        b2 = LongArray(n + 2)
        val byRight = Array(n) { ArrayList<Int>() }
        for (k in queries.indices) byRight[queries[k][1]].add(k)
        val ans = LongArray(queries.size)
        var groups = ArrayList<IntArray>()
        for (j in 0 until n) {
            val x = nums[j]
            val next = ArrayList<IntArray>()
            for (gr in groups) {
                val a = gr[0] and x
                val g = gcd(gr[1], x)
                if (next.isNotEmpty() && next.last()[0] == a && next.last()[1] == g) next.last()[3] = gr[3]
                else next.add(intArrayOf(a, g, gr[2], gr[3]))
            }
            if (next.isNotEmpty() && next.last()[0] == x && next.last()[1] == x) next.last()[3] = j
            else next.add(intArrayOf(x, x, j, j))
            groups = next
            for (gr in groups) {
                if (gr[0] == gr[1]) {
                    add(b1, gr[2], 1L)
                    add(b1, gr[3] + 1, -1L)
                    add(b2, gr[2], gr[2].toLong())
                    add(b2, gr[3] + 1, -(gr[3] + 1).toLong())
                }
            }
            for (k in byRight[j]) ans[k] = prefixSum(j) - prefixSum(queries[k][0] - 1)
        }
        return ans
    }
}
