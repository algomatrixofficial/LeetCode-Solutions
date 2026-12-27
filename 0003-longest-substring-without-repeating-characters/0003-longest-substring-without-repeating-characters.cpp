/*
Brute Force

class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        int longest = 0;
        for (int left = 0; left < (int)s.size(); left++) {
            unordered_set<char> seen;
            for (int right = left; right < (int)s.size(); right++) {
                if (seen.count(s[right])) break;
                seen.insert(s[right]);
                longest = max(longest, right - left + 1);
            }
        }
        return longest;
    }
};
*/

/*
Better Approach

class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        unordered_set<char> seen;
        int left = 0, longest = 0;
        for (int right = 0; right < (int)s.size(); right++) {
            while (seen.count(s[right])) {
                seen.erase(s[left]);
                left++;
            }
            seen.insert(s[right]);
            longest = max(longest, right - left + 1);
        }
        return longest;
    }
};
*/

class Solution {
public:
    int lengthOfLongestSubstring(string s) {
        vector<int> last(128, -1);
        int left = 0, longest = 0;
        for (int right = 0; right < (int)s.size(); right++) {
            if (last[s[right]] >= left) left = last[s[right]] + 1;
            last[s[right]] = right;
            longest = max(longest, right - left + 1);
        }
        return longest;
    }
};
