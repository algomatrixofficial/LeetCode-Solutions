/*
Brute Force

class Solution {
    lateinit var order: IntArray
    lateinit var used: BooleanArray

    fun build(nums: IntArray, pos: Int, sum: Long, k: Long): Boolean {
        if (pos == nums.size) return true
        for (i in nums.indices) {
            if (used[i] || sum + nums[i] == k) continue
            used[i] = true
            order[pos] = nums[i]
            if (build(nums, pos + 1, sum + nums[i], k)) return true
            used[i] = false
        }
        return false
    }

    fun rearrangeArray(nums: IntArray, k: Long): IntArray {
        order = IntArray(nums.size)
        used = BooleanArray(nums.size)
        return if (build(nums, 0, 0L, k)) order else IntArray(0)
    }
}
*/

/*
Better Approach

class Solution {
    fun valid(a: IntArray, k: Long): Boolean {
        var sum = 0L
        for (x in a) {
            sum += x
            if (sum == k) return false
        }
        return true
    }

    fun rearrangeArray(nums: IntArray, k: Long): IntArray {
        val a = nums.sortedArray()
        if (valid(a, k)) return a
        val n = a.size
        for (i in 0 until n)
            for (j in i + 1 until n) {
                var t = a[i]; a[i] = a[j]; a[j] = t
                if (valid(a, k)) return a
                t = a[i]; a[i] = a[j]; a[j] = t
            }
        for (j in 0 until n) {
            val b = (a.filterIndexed { idx, _ -> idx != j } + a[j]).toIntArray()
            if (valid(b, k)) return b
        }
        return IntArray(0)
    }
}
*/

class Solution {
    fun rearrangeArray(nums: IntArray, k: Long): IntArray {
        val a = nums.sortedArray()
        val n = a.size
        if (a.fold(0L) { acc, x -> acc + x } == k) return IntArray(0)
        var sum = 0L
        for (i in 0 until n) {
            sum += a[i]
            if (sum > k) break
            if (sum < k) continue
            for (j in i + 1 until n)
                if (a[j] != a[i]) {
                    val t = a[i]; a[i] = a[j]; a[j] = t
                    return a
                }
            for (j in 0 until i)
                if (a[j] != a[i]) {
                    val v = a[j]
                    System.arraycopy(a, j + 1, a, j, n - j - 1)
                    a[n - 1] = v
                    return a
                }
            return IntArray(0)
        }
        return a
    }
}
