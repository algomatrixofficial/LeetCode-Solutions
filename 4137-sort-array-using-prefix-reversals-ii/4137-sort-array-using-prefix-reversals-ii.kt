/*
Brute Force

class Solution {
    fun flip(s: Int, p: Int): Int {
        val low = s and ((1 shl (3 * p)) - 1)
        var res = s xor low
        for (i in 0 until p) res = res or (((low shr (3 * i)) and 7) shl (3 * (p - 1 - i)))
        return res
    }

    fun sortArray(nums: IntArray, pre: IntArray, cost: IntArray): Int {
        var start = 0
        var goal = 0
        for (i in nums.indices) {
            start = start or (nums[i] shl (3 * i))
            goal = goal or (i shl (3 * i))
        }
        val states = mutableListOf(start)
        val dist = HashMap<Int, Long>()
        dist[start] = Long.MAX_VALUE
        var idx = 0
        while (idx < states.size) {
            for (p in pre) {
                val t = flip(states[idx], p)
                if (t !in dist) {
                    dist[t] = Long.MAX_VALUE
                    states.add(t)
                }
            }
            idx++
        }
        if (goal !in dist) return -1
        dist[start] = 0L
        var changed = true
        while (changed) {
            changed = false
            for (s in states) {
                val d = dist[s]!!
                if (d == Long.MAX_VALUE) continue
                for (k in pre.indices) {
                    val t = flip(s, pre[k])
                    if (d + cost[k] < dist[t]!!) {
                        dist[t] = d + cost[k]
                        changed = true
                    }
                }
            }
        }
        return dist[goal]!!.toInt()
    }
}
*/

/*
Better Approach

class Solution {
    fun sortArray(nums: IntArray, pre: IntArray, cost: IntArray): Int {
        val goal = nums.sorted()
        val dist = HashMap<List<Int>, Long>()
        val pq = java.util.PriorityQueue<Pair<Long, List<Int>>>(compareBy { it.first })
        dist[nums.toList()] = 0L
        pq.add(Pair(0L, nums.toList()))
        while (pq.isNotEmpty()) {
            val (d, s) = pq.poll()
            if (s == goal) return d.toInt()
            if (d > dist[s]!!) continue
            for (k in pre.indices) {
                val t = s.subList(0, pre[k]).reversed() + s.subList(pre[k], s.size)
                val nd = d + cost[k]
                if (nd < (dist[t] ?: Long.MAX_VALUE)) {
                    dist[t] = nd
                    pq.add(Pair(nd, t))
                }
            }
        }
        return -1
    }
}
*/

class Solution {
    fun flip(s: Int, p: Int): Int {
        val low = s and ((1 shl (3 * p)) - 1)
        var res = s xor low
        for (i in 0 until p) res = res or (((low shr (3 * i)) and 7) shl (3 * (p - 1 - i)))
        return res
    }

    fun sortArray(nums: IntArray, pre: IntArray, cost: IntArray): Int {
        var start = 0
        var goal = 0
        for (i in nums.indices) {
            start = start or (nums[i] shl (3 * i))
            goal = goal or (i shl (3 * i))
        }
        val dist = HashMap<Int, Long>()
        val pq = java.util.PriorityQueue<LongArray>(compareBy { it[0] })
        dist[start] = 0L
        pq.add(longArrayOf(0L, start.toLong()))
        while (pq.isNotEmpty()) {
            val top = pq.poll()
            val d = top[0]
            val s = top[1].toInt()
            if (s == goal) return d.toInt()
            if (d > dist[s]!!) continue
            for (k in pre.indices) {
                val t = flip(s, pre[k])
                val nd = d + cost[k]
                if (nd < (dist[t] ?: Long.MAX_VALUE)) {
                    dist[t] = nd
                    pq.add(longArrayOf(nd, t.toLong()))
                }
            }
        }
        return -1
    }
}
