/*
Brute Force

class Solution {
    fun minOperations(nums: IntArray): Int {
        val a = nums.copyOf()
        val n = a.size
        var ops = 0
        while (true) {
            var i = 0
            while (i < n / 2 && a[i] == a[n - 1 - i]) i++
            if (i == n / 2) return ops
            val x = a[i]
            val y = a[n - 1 - i]
            for (j in 0 until n) if (a[j] == x) a[j] = y
            ops++
        }
    }
}
*/

/*
Better Approach

class Solution {
    fun minOperations(nums: IntArray): Int {
        val n = nums.size
        val adj = HashMap<Int, MutableList<Int>>()
        for (i in 0 until n / 2) {
            val x = nums[i]
            val y = nums[n - 1 - i]
            if (x == y) continue
            adj.getOrPut(x) { mutableListOf() }.add(y)
            adj.getOrPut(y) { mutableListOf() }.add(x)
        }
        val seen = HashSet<Int>()
        var ops = 0
        for (start in adj.keys) {
            if (!seen.add(start)) continue
            val stack = mutableListOf(start)
            var size = 0
            while (stack.isNotEmpty()) {
                val v = stack.removeAt(stack.size - 1)
                size++
                for (w in adj[v]!!) if (seen.add(w)) stack.add(w)
            }
            ops += size - 1
        }
        return ops
    }
}
*/

class Solution {
    val parent = HashMap<Int, Int>()

    fun find(start: Int): Int {
        var x = start
        parent.putIfAbsent(x, x)
        while (parent[x] != x) {
            parent[x] = parent[parent[x]!!]!!
            x = parent[x]!!
        }
        return x
    }

    fun minOperations(nums: IntArray): Int {
        val n = nums.size
        var ops = 0
        for (i in 0 until n / 2) {
            val a = find(nums[i])
            val b = find(nums[n - 1 - i])
            if (a != b) {
                parent[a] = b
                ops++
            }
        }
        return ops
    }
}
