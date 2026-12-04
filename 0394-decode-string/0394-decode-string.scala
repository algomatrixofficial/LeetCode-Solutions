/*
Brute Force

object Solution {
    def decodeString(s: String): String = {
        var str = s
        while (str.contains(']')) {
            val close = str.indexOf(']')
            val open = str.lastIndexOf('[', close)
            var start = open
            while (start > 0 && str(start - 1).isDigit) start -= 1
            val k = str.substring(start, open).toInt
            str = str.substring(0, start) + str.substring(open + 1, close) * k + str.substring(close + 1)
        }
        str
    }
}
*/

/*
Better Approach

object Solution {
    def decodeString(s: String): String = {
        var i = 0
        def decode(): String = {
            val res = new StringBuilder
            while (i < s.length && s(i) != ']') {
                if (s(i).isDigit) {
                    var k = 0
                    while (s(i).isDigit) {
                        k = k * 10 + (s(i) - '0')
                        i += 1
                    }
                    i += 1
                    val inner = decode()
                    i += 1
                    res.append(inner * k)
                } else {
                    res.append(s(i))
                    i += 1
                }
            }
            res.toString
        }
        decode()
    }
}
*/

object Solution {
    def decodeString(s: String): String = {
        val stack = scala.collection.mutable.Stack[(String, Int)]()
        var cur = new StringBuilder
        var k = 0
        for (c <- s) {
            if (c.isDigit) k = k * 10 + (c - '0')
            else if (c == '[') {
                stack.push((cur.toString, k))
                cur = new StringBuilder
                k = 0
            } else if (c == ']') {
                val (prev, times) = stack.pop()
                cur = new StringBuilder(prev + cur.toString * times)
            } else cur.append(c)
        }
        cur.toString
    }
}
