/*
Brute Force

public class Solution {
    public int LengthOfLongestSubstring(string s) {
        int longest = 0;
        for (int left = 0; left < s.Length; left++) {
            var seen = new HashSet<char>();
            for (int right = left; right < s.Length; right++) {
                if (seen.Contains(s[right])) break;
                seen.Add(s[right]);
                longest = Math.Max(longest, right - left + 1);
            }
        }
        return longest;
    }
}
*/

/*
Better Approach

public class Solution {
    public int LengthOfLongestSubstring(string s) {
        var seen = new HashSet<char>();
        int left = 0, longest = 0;
        for (int right = 0; right < s.Length; right++) {
            while (seen.Contains(s[right])) {
                seen.Remove(s[left]);
                left++;
            }
            seen.Add(s[right]);
            longest = Math.Max(longest, right - left + 1);
        }
        return longest;
    }
}
*/

public class Solution {
    public int LengthOfLongestSubstring(string s) {
        int[] last = new int[128];
        Array.Fill(last, -1);
        int left = 0, longest = 0;
        for (int right = 0; right < s.Length; right++) {
            char c = s[right];
            if (last[c] >= left) left = last[c] + 1;
            last[c] = right;
            longest = Math.Max(longest, right - left + 1);
        }
        return longest;
    }
}
