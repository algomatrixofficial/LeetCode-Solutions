/*
Brute Force

class Solution {
    fun calculateScore(word: String, chars: String, limits: IntArray): Int {
        var score = 0
        for (i in chars.indices) {
            var used = 0
            for (c in word)
                if (c == chars[i] && used < limits[i]) {
                    used++
                    score++
                }
        }
        return score
    }
}
*/

class Solution {
    fun calculateScore(word: String, chars: String, limits: IntArray): Int {
        val cnt = IntArray(26)
        for (c in word) cnt[c - 'a']++
        return chars.indices.sumOf { minOf(cnt[chars[it] - 'a'], limits[it]) }
    }
}
