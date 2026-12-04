/*
Brute Force

class Solution {
    fun lastRemaining(n: Int): Int {
        var v = (1..n).toList()
        var left = true
        while (v.size > 1) {
            val start = if (left || v.size % 2 == 1) 1 else 0
            v = v.filterIndexed { i, _ -> i >= start && (i - start) % 2 == 0 }
            left = !left
        }
        return v[0]
    }
}
*/

/*
Better Approach

class Solution {
    fun lastRemaining(n: Int): Int {
        if (n == 1) return 1
        return 2 * (n / 2 + 1 - lastRemaining(n / 2))
    }
}
*/

class Solution {
    fun lastRemaining(n: Int): Int {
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
        return head
    }
}
