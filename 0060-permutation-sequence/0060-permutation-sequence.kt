/*
Brute Force

class Solution {
    fun getPermutation(n: Int, k: Int): String {
        val s = CharArray(n) { '1' + it }
        repeat(k - 1) {
            var i = n - 2
            while (i >= 0 && s[i] >= s[i + 1]) i--
            var j = n - 1
            while (s[j] <= s[i]) j--
            val c = s[i]
            s[i] = s[j]
            s[j] = c
            s.reverse(i + 1, n)
        }
        return String(s)
    }
}
*/

/*
Better Approach

class Solution {
    fun getPermutation(n: Int, k: Int): String {
        var count = 0
        val used = BooleanArray(n + 1)
        val cur = StringBuilder()
        fun dfs(): Boolean {
            if (cur.length == n) return ++count == k
            for (d in 1..n) {
                if (used[d]) continue
                used[d] = true
                cur.append(d)
                if (dfs()) return true
                cur.deleteCharAt(cur.length - 1)
                used[d] = false
            }
            return false
        }
        dfs()
        return cur.toString()
    }
}
*/

class Solution {
    fun getPermutation(n: Int, k: Int): String {
        val fact = IntArray(n + 1)
        fact[0] = 1
        for (i in 1..n) fact[i] = fact[i - 1] * i
        val digits = MutableList(n) { it + 1 }
        var r = k - 1
        val sb = StringBuilder()
        for (i in n downTo 1) {
            val idx = r / fact[i - 1]
            r %= fact[i - 1]
            sb.append(digits.removeAt(idx))
        }
        return sb.toString()
    }
}
