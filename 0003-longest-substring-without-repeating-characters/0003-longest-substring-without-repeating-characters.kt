/*
Brute Force

class Solution {
    fun lengthOfLongestSubstring(s: String): Int {
        var longest = 0
        for (left in s.indices) {
            val seen = HashSet<Char>()
            for (right in left until s.length) {
                if (s[right] in seen) break
                seen.add(s[right])
                longest = maxOf(longest, right - left + 1)
            }
        }
        return longest
    }
}
*/

/*
Better Approach

class Solution {
    fun lengthOfLongestSubstring(s: String): Int {
        val seen = HashSet<Char>()
        var left = 0
        var longest = 0
        for (right in s.indices) {
            while (s[right] in seen) {
                seen.remove(s[left])
                left++
            }
            seen.add(s[right])
            longest = maxOf(longest, right - left + 1)
        }
        return longest
    }
}
*/

class Solution {
    fun lengthOfLongestSubstring(s: String): Int {
        val last = IntArray(128) { -1 }
        var left = 0
        var longest = 0
        for (right in s.indices) {
            val c = s[right].code
            if (last[c] >= left) left = last[c] + 1
            last[c] = right
            longest = maxOf(longest, right - left + 1)
        }
        return longest
    }
}
