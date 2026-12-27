/*
Brute Force

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        let chars = Array(s)
        var longest = 0
        for left in 0..<chars.count {
            var seen = Set<Character>()
            for right in left..<chars.count {
                if seen.contains(chars[right]) { break }
                seen.insert(chars[right])
                longest = max(longest, right - left + 1)
            }
        }
        return longest
    }
}
*/

/*
Better Approach

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        let chars = Array(s)
        var seen = Set<Character>()
        var left = 0, longest = 0
        for right in 0..<chars.count {
            while seen.contains(chars[right]) {
                seen.remove(chars[left])
                left += 1
            }
            seen.insert(chars[right])
            longest = max(longest, right - left + 1)
        }
        return longest
    }
}
*/

class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        let chars = Array(s.utf8)
        var last = [Int](repeating: -1, count: 256)
        var left = 0, longest = 0
        for right in 0..<chars.count {
            let c = Int(chars[right])
            if last[c] >= left { left = last[c] + 1 }
            last[c] = right
            longest = max(longest, right - left + 1)
        }
        return longest
    }
}
