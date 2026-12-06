/*
Brute Force

class Solution {
    fun candyDistribution(numAdults: Int, numChildren: Int): Int {
        val adults = ArrayDeque<Int>()
        val children = ArrayDeque<Int>()
        repeat(numAdults) { adults.addLast(0) }
        repeat(numChildren) { children.addLast(0) }
        children.addLast(1)
        var t = 0
        while (true) {
            var forKids = 8
            var forAdults = 4
            if (children.size < forKids) forAdults += forKids - children.size
            if (adults.size < forAdults) forKids += forAdults - adults.size
            repeat(minOf(forAdults, adults.size)) { adults.removeFirst() }
            repeat(minOf(forKids, children.size)) {
                if (children.removeFirst() == 1) return t
            }
            t += 5
        }
    }
}
*/

/*
Better Approach

class Solution {
    fun candyDistribution(numAdults: Int, numChildren: Int): Int {
        var adults = numAdults
        var kids = numChildren + 1
        var t = 0
        while (true) {
            val kidsGet = minOf(kids, 8 + maxOf(0, 4 - adults))
            val adultsGet = minOf(adults, 4 + maxOf(0, 8 - kids))
            if (kidsGet >= kids) return t
            kids -= kidsGet
            adults -= adultsGet
            t += 5
        }
    }
}
*/

class Solution {
    fun candyDistribution(numAdults: Int, numChildren: Int): Int {
        val kids = numChildren + 1
        val bags = minOf((kids + 7) / 8, (kids + numAdults + 11) / 12)
        return 5 * (bags - 1)
    }
}
