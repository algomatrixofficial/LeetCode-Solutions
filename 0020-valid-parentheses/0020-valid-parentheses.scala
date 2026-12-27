/*
Brute Force

object Solution {
    def isValid(s: String): Boolean = {
        val sb = new StringBuilder(s)
        var found = true
        while (found) {
            found = false
            var i = 0
            while (!found && i + 1 < sb.length) {
                val two = sb.substring(i, i + 2)
                if (two == "()" || two == "[]" || two == "{}") {
                    sb.delete(i, i + 2)
                    found = true
                }
                i += 1
            }
        }
        sb.isEmpty
    }
}
*/

/*
Better Approach

object Solution {
    def isValid(s: String): Boolean = {
        val stack = scala.collection.mutable.Stack[Char]()
        for (v <- s) {
            if (v == '(' || v == '[' || v == '{') stack.push(v)
            else {
                if (stack.isEmpty) return false
                val two = "" + stack.pop() + v
                if (two != "()" && two != "[]" && two != "{}") return false
            }
        }
        stack.isEmpty
    }
}
*/

object Solution {
    def isValid(s: String): Boolean = {
        if (s.length % 2 == 1) return false
        val stack = scala.collection.mutable.Stack[Char]()
        for (v <- s) {
            v match {
                case '(' => stack.push(')')
                case '[' => stack.push(']')
                case '{' => stack.push('}')
                case _ => if (stack.isEmpty || stack.pop() != v) return false
            }
        }
        stack.isEmpty
    }
}
