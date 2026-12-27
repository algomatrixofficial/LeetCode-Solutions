/*
Brute Force

class Solution {
  int lengthOfLongestSubstring(String s) {
    int longest = 0;
    for (int left = 0; left < s.length; left++) {
      Set<int> seen = {};
      for (int right = left; right < s.length; right++) {
        if (seen.contains(s.codeUnitAt(right))) break;
        seen.add(s.codeUnitAt(right));
        if (right - left + 1 > longest) longest = right - left + 1;
      }
    }
    return longest;
  }
}
*/

/*
Better Approach

class Solution {
  int lengthOfLongestSubstring(String s) {
    Set<int> seen = {};
    int left = 0, longest = 0;
    for (int right = 0; right < s.length; right++) {
      while (seen.contains(s.codeUnitAt(right))) {
        seen.remove(s.codeUnitAt(left));
        left++;
      }
      seen.add(s.codeUnitAt(right));
      if (right - left + 1 > longest) longest = right - left + 1;
    }
    return longest;
  }
}
*/

class Solution {
  int lengthOfLongestSubstring(String s) {
    List<int> last = List.filled(128, -1);
    int left = 0, longest = 0;
    for (int right = 0; right < s.length; right++) {
      int c = s.codeUnitAt(right);
      if (last[c] >= left) left = last[c] + 1;
      last[c] = right;
      if (right - left + 1 > longest) longest = right - left + 1;
    }
    return longest;
  }
}
