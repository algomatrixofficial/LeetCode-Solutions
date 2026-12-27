/*
Brute Force

class Solution {
    fun isValid(s: String): Boolean {
        val sb = StringBuilder(s)
        var found = true
        while (found) {
            found = false
            for (i in 0 until sb.length - 1) {
                val two = sb.substring(i, i + 2)
                if (two == "()" || two == "[]" || two == "{}") {
                    sb.delete(i, i + 2)
                    found = true
                    break
                }
            }
        }
        return sb.isEmpty()
    }
}
*/

/*
Better Approach

class Solution {
    fun isValid(s: String): Boolean {
        val stack = ArrayList<Char>()
        for (v in s) {
            if (v == '(' || v == '[' || v == '{') stack.add(v)
            else {
                if (stack.isEmpty()) return false
                val two = "" + stack.removeAt(stack.size - 1) + v
                if (two != "()" && two != "[]" && two != "{}") return false
            }
        }
        return stack.isEmpty()
    }
}
*/

class Solution {
    fun isValid(s: String): Boolean {
        if (s.length % 2 == 1) return false
        val stack = ArrayList<Char>()
        for (v in s) {
            when (v) {
                '(' -> stack.add(')')
                '[' -> stack.add(']')
                '{' -> stack.add('}')
                else -> if (stack.isEmpty() || stack.removeAt(stack.size - 1) != v) return false
            }
        }
        return stack.isEmpty()
    }
}
