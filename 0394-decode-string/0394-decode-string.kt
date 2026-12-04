/*
Brute Force

class Solution {
    fun decodeString(s: String): String {
        var str = s
        while (']' in str) {
            val close = str.indexOf(']')
            val open = str.lastIndexOf('[', close)
            var start = open
            while (start > 0 && str[start - 1].isDigit()) start--
            val k = str.substring(start, open).toInt()
            str = str.substring(0, start) + str.substring(open + 1, close).repeat(k) + str.substring(close + 1)
        }
        return str
    }
}
*/

/*
Better Approach

class Solution {
    var i = 0

    fun decode(s: String): String {
        val res = StringBuilder()
        while (i < s.length && s[i] != ']') {
            if (s[i].isDigit()) {
                var k = 0
                while (s[i].isDigit()) k = k * 10 + (s[i++] - '0')
                i++
                val inner = decode(s)
                i++
                res.append(inner.repeat(k))
            } else {
                res.append(s[i++])
            }
        }
        return res.toString()
    }

    fun decodeString(s: String): String {
        i = 0
        return decode(s)
    }
}
*/

class Solution {
    fun decodeString(s: String): String {
        val counts = ArrayDeque<Int>()
        val strs = ArrayDeque<StringBuilder>()
        var cur = StringBuilder()
        var k = 0
        for (c in s) {
            when {
                c.isDigit() -> k = k * 10 + (c - '0')
                c == '[' -> {
                    counts.addLast(k)
                    strs.addLast(cur)
                    k = 0
                    cur = StringBuilder()
                }
                c == ']' -> {
                    val prev = strs.removeLast()
                    val times = counts.removeLast()
                    repeat(times) { prev.append(cur) }
                    cur = prev
                }
                else -> cur.append(c)
            }
        }
        return cur.toString()
    }
}
