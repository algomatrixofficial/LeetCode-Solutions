/*
Brute Force

class Solution {
    fun decryptMessage(s: String): String {
        val words = ArrayList<String>()
        for (token in s.split(" ")) {
            val pos = token.indexOf('#')
            val key = token.substring(pos + 1).toLong() % 26
            val letters = token.substring(0, pos).toCharArray()
            for (i in letters.indices) {
                var step = 0L
                while (step < key) {
                    letters[i] = if (letters[i] == 'a') 'z' else letters[i] - 1
                    step++
                }
            }
            words.add(String(letters))
        }
        return words.joinToString(" ")
    }
}
*/

/*
Better Approach

class Solution {
    fun decryptMessage(s: String): String {
        return s.split(" ").joinToString(" ") { token ->
            val (letters, key) = token.split("#")
            val shift = (key.toLong() % 26).toInt()
            letters.map { c -> 'a' + (c - 'a' - shift + 26) % 26 }.joinToString("")
        }
    }
}
*/

class Solution {
    fun decryptMessage(s: String): String {
        val result = StringBuilder()
        val n = s.length
        var i = 0
        while (i < n) {
            val start = i
            while (s[i] != '#') i++
            val end = i++
            var shift = 0
            while (i < n && s[i] != ' ') shift = (shift * 10 + (s[i++] - '0')) % 26
            if (result.isNotEmpty()) result.append(' ')
            for (j in start until end) result.append('a' + (s[j] - 'a' - shift + 26) % 26)
            i++
        }
        return result.toString()
    }
}
