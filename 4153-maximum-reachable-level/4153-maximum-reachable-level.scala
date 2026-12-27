/*
Brute Force

object Solution {
    def maxLevel(x: Int, fastRate: Int, slowRate: Int, t: Int): Int = {
        var level = x
        var time = t
        var going = true
        while (going && level < 100) {
            val cost = if (level < 70) fastRate else slowRate
            if (time < cost) going = false
            else {
                time -= cost
                level += 1
            }
        }
        level
    }
}
*/

object Solution {
    def maxLevel(x: Int, fastRate: Int, slowRate: Int, t: Int): Int = {
        var level = x
        var time = t
        if (level < 70) {
            val k = math.min(70 - level, time / fastRate)
            level += k
            time -= k * fastRate
        }
        if (level >= 70) level += math.min(100 - level, time / slowRate)
        level
    }
}
