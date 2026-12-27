/*
Brute Force

class Solution {
    public int lengthOfLongestSubstring(String s) {
        int longest = 0;
        for (int left = 0; left < s.length(); left++) {
            Set<Character> seen = new HashSet<>();
            for (int right = left; right < s.length(); right++) {
                if (seen.contains(s.charAt(right))) break;
                seen.add(s.charAt(right));
                longest = Math.max(longest, right - left + 1);
            }
        }
        return longest;
    }
}
*/

/*
Better Approach

class Solution {
    public int lengthOfLongestSubstring(String s) {
        Set<Character> seen = new HashSet<>();
        int left = 0, longest = 0;
        for (int right = 0; right < s.length(); right++) {
            while (seen.contains(s.charAt(right))) {
                seen.remove(s.charAt(left));
                left++;
            }
            seen.add(s.charAt(right));
            longest = Math.max(longest, right - left + 1);
        }
        return longest;
    }
}
*/

class Solution {
    public int lengthOfLongestSubstring(String s) {
        int[] last = new int[128];
        Arrays.fill(last, -1);
        int left = 0, longest = 0;
        for (int right = 0; right < s.length(); right++) {
            char c = s.charAt(right);
            if (last[c] >= left) left = last[c] + 1;
            last[c] = right;
            longest = Math.max(longest, right - left + 1);
        }
        return longest;
    }
}
