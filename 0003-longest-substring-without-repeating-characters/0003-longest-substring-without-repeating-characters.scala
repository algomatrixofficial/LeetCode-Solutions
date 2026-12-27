/*
Brute Force

object Solution {
    def lengthOfLongestSubstring(s: String): Int = {
        var longest = 0
        for (left <- s.indices) {
            val seen = scala.collection.mutable.HashSet[Char]()
            var right = left
            while (right < s.length && !seen.contains(s(right))) {
                seen += s(right)
                longest = math.max(longest, right - left + 1)
                right += 1
            }
        }
        longest
    }
}
*/

/*
Better Approach

object Solution {
    def lengthOfLongestSubstring(s: String): Int = {
        val seen = scala.collection.mutable.HashSet[Char]()
        var left = 0
        var longest = 0
        for (right <- s.indices) {
            while (seen.contains(s(right))) {
                seen -= s(left)
                left += 1
            }
            seen += s(right)
            longest = math.max(longest, right - left + 1)
        }
        longest
    }
}
*/

object Solution {
    def lengthOfLongestSubstring(s: String): Int = {
        val last = Array.fill(128)(-1)
        var left = 0
        var longest = 0
        for (right <- s.indices) {
            val c = s(right).toInt
            if (last(c) >= left) left = last(c) + 1
            last(c) = right
            longest = math.max(longest, right - left + 1)
        }
        longest
    }
}
