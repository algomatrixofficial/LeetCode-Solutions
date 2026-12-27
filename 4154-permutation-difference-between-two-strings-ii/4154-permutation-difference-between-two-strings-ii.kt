/*
Brute Force

class Solution {
    fun findPermutationDifference(s: String, t: String): Long {
        val n = s.length
        val used = BooleanArray(n)
        var total = 0L
        for (i in 0 until n) {
            for (j in 0 until n) {
                if (!used[j] && t[j] == s[i]) {
                    used[j] = true
                    total += Math.abs(i - j)
                    break
                }
            }
        }
        return total
    }
}
*/

class Solution {
    fun findPermutationDifference(s: String, t: String): Long {
        val n = s.length
        val cnt = IntArray(27)
        for (j in 0 until n) cnt[t[j] - 'a' + 1]++
        for (c in 0 until 26) cnt[c + 1] += cnt[c]
        val pos = IntArray(n)
        val fill = cnt.copyOf()
        for (j in 0 until n) pos[fill[t[j] - 'a']++] = j
        val ptr = cnt.copyOf()
        var total = 0L
        for (i in 0 until n) total += Math.abs(i - pos[ptr[s[i] - 'a']++])
        return total
    }
}
