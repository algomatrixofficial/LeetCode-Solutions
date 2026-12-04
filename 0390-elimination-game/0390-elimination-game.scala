/*
Brute Force

object Solution {
    def lastRemaining(n: Int): Int = {
        var v = (1 to n).toVector
        var left = true
        while (v.length > 1) {
            val start = if (left || v.length % 2 == 1) 1 else 0
            v = (start until v.length by 2).map(v(_)).toVector
            left = !left
        }
        v(0)
    }
}
*/

/*
Better Approach

object Solution {
    def lastRemaining(n: Int): Int = {
        if (n == 1) 1 else 2 * (n / 2 + 1 - lastRemaining(n / 2))
    }
}
*/

object Solution {
    def lastRemaining(n: Int): Int = {
        var head = 1
        var step = 1
        var remaining = n
        var left = true
        while (remaining > 1) {
            if (left || remaining % 2 == 1) head += step
            remaining /= 2
            step *= 2
            left = !left
        }
        head
    }
}
