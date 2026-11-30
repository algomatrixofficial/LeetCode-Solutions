/*
Brute Force

object Solution {
    def calculate(s: String): Int = {
        var i = 0
        def parse(): Int = {
            var res = 0
            var sign = 1
            while (i < s.length) {
                val c = s(i)
                if (c.isDigit) {
                    var num = 0
                    while (i < s.length && s(i).isDigit) {
                        num = num * 10 + (s(i) - '0')
                        i += 1
                    }
                    res += sign * num
                } else if (c == '(') {
                    i += 1
                    res += sign * parse()
                } else if (c == ')') {
                    i += 1
                    return res
                } else {
                    if (c == '+') sign = 1
                    else if (c == '-') sign = -1
                    i += 1
                }
            }
            res
        }
        parse()
    }
}
*/

/*
Better Approach

object Solution {
    def calculate(s: String): Int = {
        val signs = scala.collection.mutable.Stack[Int](1)
        var sign = 1
        var res = 0
        var i = 0
        while (i < s.length) {
            val c = s(i)
            if (c.isDigit) {
                var num = 0
                while (i < s.length && s(i).isDigit) {
                    num = num * 10 + (s(i) - '0')
                    i += 1
                }
                res += sign * num
            } else {
                if (c == '+') sign = signs.top
                else if (c == '-') sign = -signs.top
                else if (c == '(') signs.push(sign)
                else if (c == ')') signs.pop()
                i += 1
            }
        }
        res
    }
}
*/

object Solution {
    def calculate(s: String): Int = {
        val st = scala.collection.mutable.Stack[Int]()
        var res = 0
        var sign = 1
        var num = 0
        for (c <- s) {
            if (c.isDigit) {
                num = num * 10 + (c - '0')
            } else if (c == '+' || c == '-') {
                res += sign * num
                num = 0
                sign = if (c == '+') 1 else -1
            } else if (c == '(') {
                st.push(res)
                st.push(sign)
                res = 0
                sign = 1
            } else if (c == ')') {
                res += sign * num
                num = 0
                res *= st.pop()
                res += st.pop()
            }
        }
        res + sign * num
    }
}
