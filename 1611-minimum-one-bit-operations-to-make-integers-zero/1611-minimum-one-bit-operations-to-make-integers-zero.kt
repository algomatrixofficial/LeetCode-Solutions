/*
Brute Force

class Solution {
    fun minimumOneBitOperations(n: Int): Int {
        if (n == 0) return 0
        var limit = 1
        while (limit <= n) limit = limit shl 1
        val dist = IntArray(limit) { -1 }
        val q = java.util.ArrayDeque<Int>()
        dist[0] = 0
        q.add(0)
        while (q.isNotEmpty()) {
            val x = q.poll()
            if (x == n) return dist[x]
            val low = x and -x
            val next = mutableListOf(x xor 1)
            if (low != 0 && (low shl 1) < limit) next.add(x xor (low shl 1))
            for (y in next) {
                if (dist[y] == -1) {
                    dist[y] = dist[x] + 1
                    q.add(y)
                }
            }
        }
        return dist[n]
    }
}
*/

/*
Better Approach

class Solution {
    fun minimumOneBitOperations(n: Int): Int {
        if (n == 0) return 0
        val b = 31 - Integer.numberOfLeadingZeros(n)
        return ((1 shl (b + 1)) - 1) - minimumOneBitOperations(n xor (1 shl b))
    }
}
*/

class Solution {
    fun minimumOneBitOperations(n: Int): Int {
        var x = n
        var ans = 0
        while (x != 0) {
            ans = ans xor x
            x = x shr 1
        }
        return ans
    }
}
