/*
Brute Force

func lengthOfLongestSubstring(s string) int {
    longest := 0
    for left := 0; left < len(s); left++ {
        seen := map[byte]bool{}
        for right := left; right < len(s); right++ {
            if seen[s[right]] {
                break
            }
            seen[s[right]] = true
            longest = max(longest, right-left+1)
        }
    }
    return longest
}
*/

/*
Better Approach

func lengthOfLongestSubstring(s string) int {
    seen := map[byte]bool{}
    left, longest := 0, 0
    for right := 0; right < len(s); right++ {
        for seen[s[right]] {
            delete(seen, s[left])
            left++
        }
        seen[s[right]] = true
        longest = max(longest, right-left+1)
    }
    return longest
}
*/

func lengthOfLongestSubstring(s string) int {
    last := make([]int, 128)
    for i := range last {
        last[i] = -1
    }
    left, longest := 0, 0
    for right := 0; right < len(s); right++ {
        c := s[right]
        if last[c] >= left {
            left = last[c] + 1
        }
        last[c] = right
        longest = max(longest, right-left+1)
    }
    return longest
}
