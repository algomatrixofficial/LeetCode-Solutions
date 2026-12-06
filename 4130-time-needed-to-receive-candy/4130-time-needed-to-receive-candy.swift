/*
Brute Force

class Solution {
    func candyDistribution(_ numAdults: Int, _ numChildren: Int) -> Int {
        var adults = [Int](repeating: 0, count: numAdults)
        var children = [Int](repeating: 0, count: numChildren) + [1]
        var t = 0
        while true {
            var forKids = 8, forAdults = 4
            if children.count < forKids { forAdults += forKids - children.count }
            if adults.count < forAdults { forKids += forAdults - adults.count }
            adults.removeFirst(min(forAdults, adults.count))
            for _ in 0..<min(forKids, children.count) {
                if children.removeFirst() == 1 { return t }
            }
            t += 5
        }
    }
}
*/

/*
Better Approach

class Solution {
    func candyDistribution(_ numAdults: Int, _ numChildren: Int) -> Int {
        var adults = numAdults, kids = numChildren + 1, t = 0
        while true {
            let kidsGet = min(kids, 8 + max(0, 4 - adults))
            let adultsGet = min(adults, 4 + max(0, 8 - kids))
            if kidsGet >= kids { return t }
            kids -= kidsGet
            adults -= adultsGet
            t += 5
        }
    }
}
*/

class Solution {
    func candyDistribution(_ numAdults: Int, _ numChildren: Int) -> Int {
        let kids = numChildren + 1
        let bags = min((kids + 7) / 8, (kids + numAdults + 11) / 12)
        return 5 * (bags - 1)
    }
}
