/*
Brute Force

object Solution {
    def candyDistribution(numAdults: Int, numChildren: Int): Int = {
        val adults = scala.collection.mutable.Queue.fill(numAdults)(0)
        val children = scala.collection.mutable.Queue.fill(numChildren)(0)
        children.enqueue(1)
        var t = 0
        while (true) {
            var forKids = 8
            var forAdults = 4
            if (children.size < forKids) forAdults += forKids - children.size
            if (adults.size < forAdults) forKids += forAdults - adults.size
            for (_ <- 0 until math.min(forAdults, adults.size)) adults.dequeue()
            for (_ <- 0 until math.min(forKids, children.size)) {
                if (children.dequeue() == 1) return t
            }
            t += 5
        }
        t
    }
}
*/

/*
Better Approach

object Solution {
    def candyDistribution(numAdults: Int, numChildren: Int): Int = {
        var adults = numAdults
        var kids = numChildren + 1
        var t = 0
        while (math.min(kids, 8 + math.max(0, 4 - adults)) < kids) {
            val kidsGet = math.min(kids, 8 + math.max(0, 4 - adults))
            val adultsGet = math.min(adults, 4 + math.max(0, 8 - kids))
            kids -= kidsGet
            adults -= adultsGet
            t += 5
        }
        t
    }
}
*/

object Solution {
    def candyDistribution(numAdults: Int, numChildren: Int): Int = {
        val kids = numChildren + 1
        val bags = math.min((kids + 7) / 8, (kids + numAdults + 11) / 12)
        5 * (bags - 1)
    }
}
