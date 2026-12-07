/*
Brute Force

class Solution {
    fun simulateArray(nums: IntArray, k: Int): IntArray {
        var a = nums.copyOf()
        val n = a.size
        repeat(k) {
            val updated = a.copyOf()
            for (i in 0 until n) {
                if (i > 0 && a[i] > a[i - 1]) updated[i]++
                if (i < n - 1 && a[i] <= a[i + 1]) updated[i]--
            }
            a = updated
        }
        return a
    }
}
*/

/*
Better Approach

class Solution {
    fun simulateArray(nums: IntArray, k: Int): IntArray {
        val n = nums.size
        var cur = nums.copyOf()
        var nxt = IntArray(n)
        repeat(k) {
            for (i in 0 until n) {
                var d = 0
                if (i > 0 && cur[i] > cur[i - 1]) d++
                if (i < n - 1 && cur[i] <= cur[i + 1]) d--
                nxt[i] = cur[i] + d
            }
            val t = cur; cur = nxt; nxt = t
        }
        return cur
    }
}
*/

class Solution {
    fun simulateArray(nums: IntArray, k: Int): IntArray {
        val n = nums.size
        repeat(k) {
            var prev = nums[0]
            for (i in 0 until n) {
                val cur = nums[i]
                var d = 0
                if (i > 0 && cur > prev) d++
                if (i < n - 1 && cur <= nums[i + 1]) d--
                prev = cur
                nums[i] = cur + d
            }
        }
        return nums
    }
}
