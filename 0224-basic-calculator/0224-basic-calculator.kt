/*
Brute Force

class Solution {
    var i = 0

    fun parse(s: String): Int {
        var res = 0
        var sign = 1
        while (i < s.length) {
            val c = s[i]
            if (c.isDigit()) {
                var num = 0
                while (i < s.length && s[i].isDigit()) num = num * 10 + (s[i++] - '0')
                res += sign * num
                continue
            }
            when (c) {
                '+' -> sign = 1
                '-' -> sign = -1
                '(' -> {
                    i++
                    res += sign * parse(s)
                    continue
                }
                ')' -> {
                    i++
                    return res
                }
            }
            i++
        }
        return res
    }

    fun calculate(s: String): Int {
        i = 0
        return parse(s)
    }
}
*/

/*
Better Approach

class Solution {
    fun calculate(s: String): Int {
        val signs = ArrayDeque<Int>()
        signs.addLast(1)
        var sign = 1
        var res = 0
        var i = 0
        while (i < s.length) {
            val c = s[i]
            when {
                c == '+' -> sign = signs.last()
                c == '-' -> sign = -signs.last()
                c == '(' -> signs.addLast(sign)
                c == ')' -> signs.removeLast()
                c.isDigit() -> {
                    var num = 0
                    while (i < s.length && s[i].isDigit()) num = num * 10 + (s[i++] - '0')
                    res += sign * num
                    continue
                }
            }
            i++
        }
        return res
    }
}
*/

class Solution {
    fun calculate(s: String): Int {
        val st = ArrayDeque<Int>()
        var res = 0
        var sign = 1
        var num = 0
        for (c in s) {
            when {
                c.isDigit() -> num = num * 10 + (c - '0')
                c == '+' || c == '-' -> {
                    res += sign * num
                    num = 0
                    sign = if (c == '+') 1 else -1
                }
                c == '(' -> {
                    st.addLast(res)
                    st.addLast(sign)
                    res = 0
                    sign = 1
                }
                c == ')' -> {
                    res += sign * num
                    num = 0
                    res *= st.removeLast()
                    res += st.removeLast()
                }
            }
        }
        return res + sign * num
    }
}
