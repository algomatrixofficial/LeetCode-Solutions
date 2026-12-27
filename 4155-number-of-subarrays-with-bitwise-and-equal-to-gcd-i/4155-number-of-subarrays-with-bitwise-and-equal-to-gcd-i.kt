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

    fun countSubarrays(nums: IntArray): Long {
        val n = nums.size
        var count = 0L
        for (i in 0 until n) {
            var a = nums[i]
            var g = nums[i]
            for (j in i until n) {
                a = a and nums[j]
                g = gcd(g, nums[j])
                if (a == g) count++
            }
        }
        return count
    }
}
*/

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

    fun countSubarrays(nums: IntArray): Long {
        var groups = ArrayList<IntArray>()
        var count = 0L
        for (j in nums.indices) {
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
            for (gr in groups) if (gr[0] == gr[1]) count += gr[3] - gr[2] + 1
        }
        return count
    }
}
