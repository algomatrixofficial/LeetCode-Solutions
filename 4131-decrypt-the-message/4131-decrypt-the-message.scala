/*
Brute Force

object Solution {
    def decryptMessage(s: String): String = {
        s.split(" ").map { token =>
            val Array(letters, key) = token.split("#")
            val k = key.toLong % 26
            letters.map { ch =>
                var c = ch
                var step = 0L
                while (step < k) {
                    c = if (c == 'a') 'z' else (c - 1).toChar
                    step += 1
                }
                c
            }
        }.mkString(" ")
    }
}
*/

/*
Better Approach

object Solution {
    def decryptMessage(s: String): String = {
        s.split(" ").map { token =>
            val Array(letters, key) = token.split("#")
            val shift = (key.toLong % 26).toInt
            letters.map(c => ('a' + (c - 'a' - shift + 26) % 26).toChar)
        }.mkString(" ")
    }
}
*/

object Solution {
    def decryptMessage(s: String): String = {
        val result = new StringBuilder
        val n = s.length
        var i = 0
        while (i < n) {
            val start = i
            while (s(i) != '#') i += 1
            val end = i
            i += 1
            var shift = 0
            while (i < n && s(i) != ' ') {
                shift = (shift * 10 + (s(i) - '0')) % 26
                i += 1
            }
            if (result.nonEmpty) result.append(' ')
            for (j <- start until end) result.append(('a' + (s(j) - 'a' - shift + 26) % 26).toChar)
            i += 1
        }
        result.toString
    }
}
