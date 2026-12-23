/*
Brute Force

object Solution {
    def calculateScore(word: String, chars: String, limits: Array[Int]): Int = {
        var score = 0
        for (i <- chars.indices) {
            var used = 0
            for (c <- word)
                if (c == chars(i) && used < limits(i)) {
                    used += 1
                    score += 1
                }
        }
        score
    }
}
*/

object Solution {
    def calculateScore(word: String, chars: String, limits: Array[Int]): Int = {
        val cnt = new Array[Int](26)
        for (c <- word) cnt(c - 'a') += 1
        chars.indices.map(i => math.min(cnt(chars(i) - 'a'), limits(i))).sum
    }
}
