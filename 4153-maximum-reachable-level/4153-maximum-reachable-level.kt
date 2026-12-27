/*
Brute Force

class Solution {
    fun maxLevel(x: Int, fastRate: Int, slowRate: Int, t: Int): Int {
        var level = x
        var time = t
        while (level < 100) {
            val cost = if (level < 70) fastRate else slowRate
            if (time < cost) break
            time -= cost
            level++
        }
        return level
    }
}
*/

class Solution {
    fun maxLevel(x: Int, fastRate: Int, slowRate: Int, t: Int): Int {
        var level = x
        var time = t
        if (level < 70) {
            val k = minOf(70 - level, time / fastRate)
            level += k
            time -= k * fastRate
        }
        if (level >= 70) level += minOf(100 - level, time / slowRate)
        return level
    }
}
